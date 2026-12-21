import { CategoryModule } from './categories/category.module.js';
import { ProductModule } from './products/product.module.js';
import { OrderModule } from './orders/order.module.js';
import { CouponModule } from './coupons/coupon.module.js';
import { CustomRequestModule } from './custom-requests/custom-request.module.js';
import { BannerModule } from './banners/banner.module.js';
import { SupportChatModule } from '../chat/support-chat.module.js';

export const DOMAIN_MODULES = [
  CategoryModule,
  ProductModule,
  OrderModule,
  CouponModule,
  CustomRequestModule,
  BannerModule,
  SupportChatModule,
];
