#!/usr/bin/env node
/**
 * Fills a running API with demo data: categories, products, banners, coupons,
 * customers, orders and custom requests.
 *
 *   npm run start:dev   # in another terminal
 *   npm run seed        # add --force to seed again even if products exist
 *
 * Uses ADMIN_EMAIL / ADMIN_PASSWORD from .env. Demo customer: customer@example.com / Customer@123
 */
import { readFileSync, existsSync } from 'node:fs';

const env = Object.fromEntries(
  (existsSync('.env') ? readFileSync('.env', 'utf8') : '')
    .split('\n')
    .filter((l) => l.includes('=') && !l.trim().startsWith('#'))
    .map((l) => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]),
);
const API = process.env.API_URL ?? `http://localhost:${env.PORT ?? 3000}/api/v1`;
const ADMIN = { email: env.ADMIN_EMAIL ?? 'admin@example.com', password: env.ADMIN_PASSWORD ?? 'Admin@12345' };
const FORCE = process.argv.includes('--force');

const img = (id, w = 900) => `https://images.unsplash.com/photo-${id}?w=${w}&q=80&auto=format&fit=crop`;

async function call(method, path, body, token) {
  const res = await fetch(API + path, {
    method,
    headers: { 'Content-Type': 'application/json', ...(token ? { Authorization: `Bearer ${token}` } : {}) },
    body: body ? JSON.stringify(body) : undefined,
  });
  const data = res.status === 204 ? null : await res.json().catch(() => null);
  if (!res.ok) throw Object.assign(new Error(`${method} ${path} → ${res.status} ${JSON.stringify(data?.message ?? data)}`), { status: res.status });
  return data;
}

const CATEGORIES = [
  { key: 'perfumes', nameEn: 'Perfumes', nameAr: 'عطور', imageUrl: img('1557170334-a9632e77c6e4', 600), sortOrder: 1 },
  { key: 'watches', nameEn: 'Watches', nameAr: 'ساعات', imageUrl: img('1547996160-81dfa63595aa', 600), sortOrder: 2 },
  { key: 'accessories', nameEn: 'Accessories', nameAr: 'إكسسوارات', imageUrl: img('1599643478518-a784e5dc4c8f', 600), sortOrder: 3 },
  { key: 'clothing', nameEn: 'Clothing', nameAr: 'ملابس', imageUrl: img('1490481651871-ab68de25d43d', 600), sortOrder: 4 },
];

// [category, nameEn, nameAr, price, salePrice, stock, featured, imageIds, descriptionEn, descriptionAr]
const PRODUCTS = [
  ['perfumes', 'Amber Rose Eau de Parfum 100ml', 'عطر أمبر روز 100 مل', 2450, 2090, 18, true, ['1541643600914-78b084683601'],
    'A warm floral with Damask rose over amber and soft musk. Lasts 8+ hours on skin.', 'عطر زهري دافئ بالورد الدمشقي مع العنبر والمسك الناعم، يدوم أكثر من 8 ساعات.'],
  ['perfumes', 'Midnight Blue Eau de Toilette 100ml', 'عطر ميدنايت بلو 100 مل', 2800, null, 25, true, ['1523293182086-7651a899d37f'],
    'Fresh citrus opening with a woody, aromatic heart. An everyday signature for him.', 'افتتاحية حمضيات منعشة وقلب خشبي عطري. توقيع يومي للرجل.'],
  ['perfumes', 'Rose Petal Eau de Parfum 50ml', 'عطر روز بيتال 50 مل', 1650, null, 30, false, ['1592945403244-b3fbafd7f539'],
    'Fresh-cut roses, pink pepper and white musk. Light enough for daytime.', 'ورد مقطوف حديثًا مع الفلفل الوردي والمسك الأبيض، خفيف ومناسب للنهار.'],
  ['perfumes', 'Aqua Marine Eau de Toilette 100ml', 'عطر أكوا مارين 100 مل', 1990, 1690, 22, false, ['1587017539504-67cfbddac569'],
    'Mint, green apple and tonka bean. Bright, fresh and confident.', 'نعناع وتفاح أخضر وفول التونكا. منعش وواثق.'],
  ['perfumes', 'Noir Intense Parfum 100ml', 'عطر نوار إنتنس 100 مل', 3200, null, 12, true, ['1610461888750-10bfc601b874'],
    'Leather, iris and smoked woods for the evening.', 'جلد وسوسن وأخشاب مدخنة للسهرة.'],
  ['perfumes', 'Golden Oud Extrait 75ml', 'عطر عود ذهبي إكستريت 75 مل', 4100, 3650, 8, true, ['1588405748880-12d1d2a59f75'],
    'Cambodian oud with saffron and honeyed amber. Rich and long-lasting.', 'عود كمبودي مع الزعفران والعنبر بالعسل، فاخر ويدوم طويلًا.'],
  ['perfumes', 'Black Velvet Eau de Parfum 50ml', 'عطر بلاك فيلفت 50 مل', 2250, null, 0, false, ['1594035910387-fea47794261f'],
    'Patchouli, vanilla and dark orange. Currently sold out.', 'باتشولي وفانيليا وبرتقال داكن. نفدت الكمية حاليًا.'],
  ['perfumes', 'Discovery Set, 5 x 10ml', 'مجموعة اكتشاف 5 × 10 مل', 1200, 990, 40, false, ['1615634260167-c8cdede054de'],
    'Five of our best sellers in travel sizes. A good way to find your scent.', 'خمسة من العطور الأكثر مبيعًا بأحجام السفر، وأفضل طريقة لاكتشاف عطرك.'],

  ['watches', 'Ocean Diver Chronograph', 'ساعة أوشن دايفر كرونوغراف', 8900, 7990, 6, true, ['1523170335258-f5ed11844a49'],
    'Stainless steel, 42mm, water resistant to 200m, unidirectional bezel.', 'فولاذ مقاوم للصدأ، 42 مم، مقاومة للماء حتى 200 متر، بإطار دوّار في اتجاه واحد.'],
  ['watches', 'Minimal Leather Watch, 38mm', 'ساعة مينيمال بسوار جلدي 38 مم', 2100, null, 20, false, ['1524592094714-0f0654e20314'],
    'Clean white dial, Italian leather strap, Japanese quartz movement.', 'ميناء أبيض بسيط، وسوار من الجلد الإيطالي، وحركة كوارتز يابانية.'],
  ['watches', 'Rose Gold Classic, 36mm', 'ساعة كلاسيك بالذهب الوردي 36 مم', 3400, 2950, 14, true, ['1522312346375-d1a52e2b99b3'],
    'Rose gold case with a blush dial and a mesh bracelet.', 'هيكل بلون الذهب الوردي مع ميناء وردي وسوار شبكي.'],
  ['watches', 'Steel Heritage Automatic', 'ساعة ستيل هيريتدج أوتوماتيك', 6500, null, 9, false, ['1547996160-81dfa63595aa'],
    'Automatic movement with 40-hour power reserve and sapphire crystal.', 'حركة أوتوماتيك باحتياطي طاقة 40 ساعة وزجاج سافير.'],
  ['watches', 'Racing Chronograph', 'ساعة ريسنج كرونوغراف', 5200, 4600, 11, false, ['1539874754764-5a96559165b0'],
    'Panda dial, tachymeter bezel and a steel bracelet.', 'ميناء باندا، وإطار تاكيميتر، وسوار فولاذي.'],
  ['watches', 'Active Smart Watch', 'ساعة أكتيف الذكية', 3900, null, 35, true, ['1508685096489-7aacd43bd3b1'],
    'Heart rate, GPS and sleep tracking. Up to 7 days of battery.', 'قياس النبض وتحديد الموقع وتتبّع النوم، وبطارية تدوم حتى 7 أيام.'],
  ['watches', 'Night Pilot, 44mm', 'ساعة نايت بايلوت 44 مم', 4700, null, 7, false, ['1612817159949-195b6eb9e31a'],
    'Black dial with luminous hands and a rubber strap.', 'ميناء أسود بعقارب مضيئة وسوار مطاطي.'],
  ['watches', 'Field Watch, 40mm', 'ساعة فيلد 40 مم', 1850, 1550, 16, false, ['1533139502658-0198f920d8e8'],
    'Easy-to-read dial, canvas strap and a scratch-resistant case.', 'ميناء سهل القراءة، وسوار قماشي، وهيكل مقاوم للخدش.'],

  ['accessories', 'Sapphire Drop Earrings', 'أقراط الياقوت الأزرق', 2600, null, 10, true, ['1535632066927-ab7c9ab60908'],
    'Blue crystal drops set in sterling silver with pavé detail.', 'قطرات من الكريستال الأزرق مرصّعة في فضة إسترلينية.'],
  ['accessories', 'Rose Gold Chain Bracelet', 'سوار سلسلة بلون الذهب الوردي', 950, 790, 28, false, ['1611591437281-460bfbe1220a'],
    'Gold-plated sterling silver, adjustable length.', 'فضة إسترلينية مطلية بالذهب، بطول قابل للتعديل.'],
  ['accessories', 'Urban Backpack', 'حقيبة ظهر أوربان', 1400, null, 24, false, ['1553062407-98eeb64c6a62'],
    'Water-repellent fabric with a padded 15-inch laptop sleeve.', 'قماش طارد للماء وجيب مبطّن لحاسوب محمول بمقاس 15 بوصة.'],
  ['accessories', 'Round Metal Sunglasses', 'نظارة شمسية معدنية دائرية', 1100, 890, 30, true, ['1511499767150-a48a237f0083'],
    'Polarized green lenses with a thin gold frame. UV400 protection.', 'عدسات خضراء مستقطبة بإطار ذهبي رفيع. حماية UV400.'],
  ['accessories', 'Leather Bifold Wallet', 'محفظة جلدية', 650, null, 45, false, ['1627123424574-724758594e93'],
    'Full-grain leather with six card slots.', 'جلد طبيعي مع ست خانات للبطاقات.'],
  ['accessories', 'Tan Leather Handbag', 'حقيبة يد جلدية', 2900, 2450, 9, true, ['1590874103328-eac38a683ce7'],
    'Structured top-handle bag with a detachable shoulder strap.', 'حقيبة بمقبض علوي وحزام كتف قابل للفك.'],
  ['accessories', 'Pearl Strand Necklace', 'عقد لؤلؤ', 1800, null, 12, false, ['1515562141207-7a88fb7ce338'],
    'Freshwater pearls, 45cm, with a silver clasp.', 'لؤلؤ المياه العذبة، بطول 45 سم وقفل فضي.'],
  ['accessories', 'Gold Hoop Earrings', 'أقراط دائرية ذهبية', 720, null, 33, false, ['1617038260897-41a1f14a8ca0'],
    'Chunky gold-plated hoops, light enough for all-day wear.', 'أقراط دائرية مطلية بالذهب، خفيفة ومريحة طوال اليوم.'],

  ['clothing', 'Essential Cotton T-Shirt', 'قميص قطني أساسي', 450, null, 80, false, ['1521572163474-6864f9cf17ab'],
    '100% Egyptian cotton, regular fit.', 'قطن مصري 100%، بقصّة عادية.'],
  ['clothing', 'Black Leather Jacket', 'سترة جلدية سوداء', 4800, 3990, 7, true, ['1551028719-00167b16eac5'],
    'Lambskin leather biker jacket with silver zips.', 'سترة دراجين من جلد الضأن بسحّابات فضية.'],
  ['clothing', 'Navy Check Three-Piece Suit', 'بدلة كحلية مربّعات من ثلاث قطع', 7500, null, 5, true, ['1594938298603-c8148c4dae35'],
    'Wool blend, slim fit. Jacket, waistcoat and trousers.', 'مزيج من الصوف بقصّة ضيقة: سترة وصدرية وبنطال.'],
  ['clothing', 'Oxford Shirt', 'قميص أكسفورد', 890, 750, 40, false, ['1602810318383-e386cc2a3ccf'],
    'Button-down collar, available in white, grey and burgundy.', 'ياقة بأزرار، متوفر بالأبيض والرمادي والعنابي.'],
  ['clothing', 'Slim Fit Jeans', 'بنطال جينز ضيق', 1100, null, 50, false, ['1542272604-787c3835535d'],
    'Stretch denim with a mid rise.', 'جينز مرن بخصر متوسط الارتفاع.'],
  ['clothing', 'Bomber Jacket', 'سترة بومبر', 1900, 1590, 15, false, ['1591047139829-d91aecb6caea'],
    'Lightweight satin bomber with ribbed cuffs.', 'سترة بومبر خفيفة من الساتان بأساور مضلّعة.'],
  ['clothing', 'Knit Poncho', 'بونشو محبوك', 980, null, 18, false, ['1434389677669-e08b4cac3105'],
    'Soft open-knit poncho with fringe trim.', 'بونشو محبوك ناعم بأطراف مهدّبة.'],
  ['clothing', 'Tracksuit Set', 'طقم رياضي', 1650, null, 0, false, ['1515886657613-9f3515b0c78f'],
    'Cropped hoodie and joggers. Back in stock soon.', 'هودي قصير وبنطال رياضي. يتوفر مجددًا قريبًا.'],
];

const BANNERS = [
  { titleEn: 'The oud edit', titleAr: 'مختارات العود', imageUrl: img('1588405748880-12d1d2a59f75', 1200), sortOrder: 1 },
  { titleEn: 'Watches for every wrist', titleAr: 'ساعات تناسب كل الأذواق', imageUrl: img('1524592094714-0f0654e20314', 1200), sortOrder: 2 },
  { titleEn: 'New season, new wardrobe', titleAr: 'موسم جديد وإطلالة جديدة', imageUrl: img('1483985988355-763728e1935b', 1200), sortOrder: 3 },
];

const COUPONS = [
  { code: 'WELCOME10', discountType: 'percent', value: 10, minOrderTotal: 500, usageLimit: 500 },
  { code: 'OUD250', discountType: 'fixed', value: 250, minOrderTotal: 2500, usageLimit: 100 },
  { code: 'RAMADAN20', discountType: 'percent', value: 20, minOrderTotal: 1500, expiresAt: '2027-03-31T23:59:59Z', usageLimit: 300 },
  { code: 'SUMMER15', discountType: 'percent', value: 15, expiresAt: '2026-09-01T00:00:00Z', isActive: false },
];

const CUSTOMERS = [
  { fullName: 'Demo Customer', email: 'customer@example.com', phone: '+201001234567' },
  { fullName: 'Mariam Adel', email: 'mariam.adel@example.com', phone: '+201112223344' },
  { fullName: 'Omar Hassan', email: 'omar.hassan@example.com', phone: '+201223334455' },
  { fullName: 'Nour El-Sayed', email: 'nour.elsayed@example.com', phone: '+201554445566' },
  { fullName: 'Youssef Tarek', email: 'youssef.tarek@example.com', phone: '+201065556677' },
];
const CUSTOMER_PASSWORD = 'Customer@123';

const ADDRESSES = [
  { city: 'Mansoura', street: '12 El-Gomhouria St', building: '4', phone: '+201001234567' },
  { city: 'Cairo', street: '27 Road 9, Maadi', building: '11', phone: '+201112223344' },
  { city: 'Alexandria', street: '5 Fouad St, Raml Station', building: '2', phone: '+201223334455' },
  { city: 'Giza', street: '88 Sheikh Zayed, Beverly Hills', building: '17', phone: '+201554445566' },
  { city: 'Tanta', street: '3 El-Bahr St', building: '9', phone: '+201065556677' },
];

// [customer index, [[product index, qty]...], status, couponCode?]
const ORDERS = [
  [0, [[0, 1], [19, 1]], 'delivered'],
  [0, [[8, 1]], 'shipped'],
  [0, [[24, 2], [28, 1]], 'pending'],
  [1, [[2, 1], [16, 1]], 'delivered', 'WELCOME10'],
  [1, [[21, 1]], 'confirmed'],
  [2, [[11, 1]], 'delivered'],
  [2, [[25, 1], [27, 2]], 'shipped'],
  [2, [[5, 1]], 'cancelled'],
  [3, [[10, 1], [22, 1]], 'delivered', 'OUD250'],
  [3, [[3, 2]], 'pending'],
  [4, [[13, 1]], 'confirmed'],
  [4, [[26, 1], [28, 2]], 'pending'],
  [1, [[7, 1], [23, 1]], 'delivered'],
  [3, [[17, 2], [20, 1]], 'shipped'],
];

const CUSTOM_REQUESTS = [
  [0, 'Looking for a men\'s oud perfume, 100ml, something close to a smoky leather scent.', 3500, 'quoted',
    'We can source a 100ml smoky oud blend for 3,300 EGP. Delivery in 5 days.'],
  [1, 'Do you have a rose gold watch with a small 32mm dial for a gift?', 3000, 'new', null],
  [2, 'I need a navy suit in size 52 for a wedding next month.', 8000, 'accepted', 'Size 52 is available. We reserved one for you.'],
  [4, 'Engraved silver bracelet with Arabic name.', 1200, 'done', 'Delivered. Thank you!'],
];

async function main() {
  console.log(`Seeding ${API}`);
  const { accessToken: admin } = await call('POST', '/auth/login', ADMIN);

  const existing = await call('GET', '/products?limit=1');
  if (existing.total > 0 && !FORCE) {
    console.log(`Already has ${existing.total} products. Run with --force to add the demo data anyway.`);
    return;
  }

  const cat = {};
  for (const { key, ...c } of CATEGORIES) cat[key] = (await call('POST', '/categories', c, admin)).id;
  console.log(`✓ ${CATEGORIES.length} categories`);

  const products = [];
  for (const [i, [c, nameEn, nameAr, price, salePrice, stock, isFeatured, imgs, descriptionEn, descriptionAr]] of PRODUCTS.entries()) {
    products.push(
      await call('POST', '/products', {
        nameEn, nameAr, descriptionEn, descriptionAr, price, stock, isFeatured,
        ...(salePrice ? { salePrice } : {}),
        sku: `ZZ-${c.slice(0, 3).toUpperCase()}-${String(i + 1).padStart(3, '0')}`,
        images: imgs.map((id) => img(id)),
        categoryId: cat[c],
      }, admin),
    );
  }
  console.log(`✓ ${products.length} products`);

  for (const b of BANNERS) await call('POST', '/banners', b, admin);
  console.log(`✓ ${BANNERS.length} banners`);

  for (const c of COUPONS) await call('POST', '/coupons', c, admin).catch((e) => e.status === 409 || console.warn(e.message));
  console.log(`✓ ${COUPONS.length} coupons`);

  const customers = [];
  for (const c of CUSTOMERS) {
    let token;
    try {
      token = (await call('POST', '/auth/register', { ...c, password: CUSTOMER_PASSWORD })).accessToken;
    } catch {
      token = (await call('POST', '/auth/login', { email: c.email, password: CUSTOMER_PASSWORD })).accessToken;
    }
    customers.push({ token, id: (await call('GET', '/auth/me', null, token)).id });
  }
  console.log(`✓ ${customers.length} customers (password ${CUSTOMER_PASSWORD})`);

  for (const [ci, lines, status, couponCode] of ORDERS) {
    const items = lines.map(([pi, quantity]) => {
      const p = products[pi];
      return { productId: p.id, nameEn: p.nameEn, nameAr: p.nameAr, image: p.images?.[0], quantity, unitPrice: p.salePrice ?? p.price };
    });
    const subtotal = items.reduce((s, it) => s + it.unitPrice * it.quantity, 0);
    const shippingFee = subtotal >= 3000 ? 0 : 60;
    const coupon = COUPONS.find((c) => c.code === couponCode);
    const discount = coupon ? (coupon.discountType === 'percent' ? Math.round((subtotal * coupon.value) / 100) : coupon.value) : 0;
    await call('POST', '/orders', {
      customerId: customers[ci].id, status, paymentMethod: 'cod', items, subtotal, shippingFee, discount,
      total: subtotal + shippingFee - discount, shippingAddress: { name: CUSTOMERS[ci].fullName, ...ADDRESSES[ci] },
      ...(couponCode ? { couponCode } : {}),
    }, admin);
  }
  console.log(`✓ ${ORDERS.length} orders`);

  for (const [ci, description, budget, status, adminReply] of CUSTOM_REQUESTS) {
    const r = await call('POST', '/custom-requests', { description, budget }, customers[ci].token);
    if (status !== 'new') await call('PATCH', `/custom-requests/${r.id}`, { status, ...(adminReply ? { adminReply } : {}) }, admin);
  }
  console.log(`✓ ${CUSTOM_REQUESTS.length} custom requests`);
  console.log('Done. Demo customer: customer@example.com / Customer@123');
}

main().catch((e) => {
  console.error(e.message);
  process.exit(1);
});
