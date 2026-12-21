import { ResourceDef } from '../core/models';

/** Every resource shown in the dashboard. Generated from the API spec; edit freely. */
export const RESOURCES: ResourceDef[] = [
  {
    key: 'categories',
    label: 'Categories',
    singular: 'Category',
    icon: 'category',
    route: 'categories',
    fields: [
      {
        name: 'nameEn',
        label: 'Name En',
        type: 'string',
        required: true,
        list: true
      },
      {
        name: 'nameAr',
        label: 'Name Ar',
        type: 'string',
        required: true,
        list: true
      },
      {
        name: 'imageUrl',
        label: 'Image Url',
        type: 'string'
      },
      {
        name: 'sortOrder',
        label: 'Sort Order',
        type: 'int',
        list: true
      },
      {
        name: 'isActive',
        label: 'Is Active',
        type: 'bool',
        list: true
      }
    ]
  },
  {
    key: 'products',
    label: 'Products',
    singular: 'Product',
    icon: 'inventory_2',
    route: 'products',
    fields: [
      {
        name: 'nameEn',
        label: 'Name En',
        type: 'string',
        required: true,
        list: true
      },
      {
        name: 'nameAr',
        label: 'Name Ar',
        type: 'string',
        required: true
      },
      {
        name: 'descriptionEn',
        label: 'Description En',
        type: 'text'
      },
      {
        name: 'descriptionAr',
        label: 'Description Ar',
        type: 'text'
      },
      {
        name: 'price',
        label: 'Price',
        type: 'decimal',
        required: true,
        list: true
      },
      {
        name: 'salePrice',
        label: 'Sale Price',
        type: 'decimal'
      },
      {
        name: 'stock',
        label: 'Stock',
        type: 'int',
        list: true
      },
      {
        name: 'sku',
        label: 'Sku',
        type: 'string'
      },
      {
        name: 'images',
        label: 'Images',
        type: 'jsonArray'
      },
      {
        name: 'category',
        label: 'Category',
        type: 'relation',
        list: true,
        relationRoute: 'categories',
        display: 'nameEn'
      },
      {
        name: 'isFeatured',
        label: 'Is Featured',
        type: 'bool'
      },
      {
        name: 'isActive',
        label: 'Is Active',
        type: 'bool',
        list: true
      }
    ]
  },
  {
    key: 'orders',
    label: 'Orders',
    singular: 'Order',
    icon: 'receipt_long',
    route: 'orders',
    fields: [
      {
        name: 'customer',
        label: 'Customer',
        type: 'relation',
        required: true,
        list: true,
        relationRoute: 'users',
        display: 'fullName'
      },
      {
        name: 'status',
        label: 'Status',
        type: 'enum',
        list: true,
        options: [
          'pending',
          'confirmed',
          'shipped',
          'delivered',
          'cancelled'
        ]
      },
      {
        name: 'paymentMethod',
        label: 'Payment Method',
        type: 'enum',
        list: true,
        options: [
          'cod',
          'card'
        ]
      },
      {
        name: 'items',
        label: 'Items',
        type: 'jsonArray',
        required: true
      },
      {
        name: 'subtotal',
        label: 'Subtotal',
        type: 'decimal',
        required: true
      },
      {
        name: 'shippingFee',
        label: 'Shipping Fee',
        type: 'decimal'
      },
      {
        name: 'discount',
        label: 'Discount',
        type: 'decimal'
      },
      {
        name: 'total',
        label: 'Total',
        type: 'decimal',
        required: true,
        list: true
      },
      {
        name: 'couponCode',
        label: 'Coupon Code',
        type: 'string'
      },
      {
        name: 'shippingAddress',
        label: 'Shipping Address',
        type: 'json',
        required: true
      },
      {
        name: 'notes',
        label: 'Notes',
        type: 'text'
      }
    ]
  },
  {
    key: 'coupons',
    label: 'Coupons',
    singular: 'Coupon',
    icon: 'sell',
    route: 'coupons',
    fields: [
      {
        name: 'code',
        label: 'Code',
        type: 'string',
        required: true,
        list: true
      },
      {
        name: 'discountType',
        label: 'Discount Type',
        type: 'enum',
        list: true,
        options: [
          'percent',
          'fixed'
        ]
      },
      {
        name: 'value',
        label: 'Value',
        type: 'decimal',
        required: true,
        list: true
      },
      {
        name: 'minOrderTotal',
        label: 'Min Order Total',
        type: 'decimal'
      },
      {
        name: 'expiresAt',
        label: 'Expires At',
        type: 'date',
        list: true
      },
      {
        name: 'usageLimit',
        label: 'Usage Limit',
        type: 'int'
      },
      {
        name: 'usedCount',
        label: 'Used Count',
        type: 'int',
        readOnly: true
      },
      {
        name: 'isActive',
        label: 'Is Active',
        type: 'bool',
        list: true
      }
    ]
  },
  {
    key: 'custom-requests',
    label: 'Custom requests',
    singular: 'Custom Request',
    icon: 'edit_note',
    route: 'custom-requests',
    fields: [
      {
        name: 'customer',
        label: 'Customer',
        type: 'relation',
        required: true,
        list: true,
        relationRoute: 'users',
        display: 'fullName'
      },
      {
        name: 'description',
        label: 'Description',
        type: 'text',
        required: true,
        list: true
      },
      {
        name: 'referenceImages',
        label: 'Reference Images',
        type: 'jsonArray'
      },
      {
        name: 'budget',
        label: 'Budget',
        type: 'decimal'
      },
      {
        name: 'status',
        label: 'Status',
        type: 'enum',
        list: true,
        options: [
          'new',
          'quoted',
          'accepted',
          'rejected',
          'done'
        ]
      },
      {
        name: 'adminReply',
        label: 'Admin Reply',
        type: 'text'
      }
    ]
  },
  {
    key: 'banners',
    label: 'Banners',
    singular: 'Banner',
    icon: 'view_carousel',
    route: 'banners',
    fields: [
      {
        name: 'titleEn',
        label: 'Title En',
        type: 'string',
        list: true
      },
      {
        name: 'titleAr',
        label: 'Title Ar',
        type: 'string'
      },
      {
        name: 'imageUrl',
        label: 'Image Url',
        type: 'string',
        required: true
      },
      {
        name: 'link',
        label: 'Link',
        type: 'string'
      },
      {
        name: 'sortOrder',
        label: 'Sort Order',
        type: 'int',
        list: true
      },
      {
        name: 'isActive',
        label: 'Is Active',
        type: 'bool',
        list: true
      }
    ]
  },
  {
    key: 'users',
    label: 'Users',
    singular: 'User',
    icon: 'group',
    route: 'users',
    canCreate: false,
    fields: [
      {
        name: 'fullName',
        label: 'Full name',
        type: 'string',
        list: true
      },
      {
        name: 'email',
        label: 'Email',
        type: 'string',
        list: true,
        readOnly: true
      },
      {
        name: 'phone',
        label: 'Phone',
        type: 'string',
        list: true
      },
      {
        name: 'role',
        label: 'Role',
        type: 'enum',
        options: [
          'admin',
          'customer'
        ],
        list: true
      },
      {
        name: 'isActive',
        label: 'Active',
        type: 'bool',
        list: true
      }
    ]
  }
];
