.class public final Lcom/android/systemui/common/R$styleable;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/common/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final Capability:[I

.field public static Capability_queryPatterns:I

.field public static Capability_shortcutMatchRequired:I

.field public static final ColorStateListItem:[I

.field public static ColorStateListItem_alpha:I

.field public static ColorStateListItem_android_alpha:I

.field public static ColorStateListItem_android_color:I

.field public static ColorStateListItem_android_lStar:I

.field public static ColorStateListItem_lStar:I

.field public static final FontFamily:[I

.field public static final FontFamilyFont:[I

.field public static FontFamilyFont_android_font:I

.field public static FontFamilyFont_android_fontStyle:I

.field public static FontFamilyFont_android_fontVariationSettings:I

.field public static FontFamilyFont_android_fontWeight:I

.field public static FontFamilyFont_android_ttcIndex:I

.field public static FontFamilyFont_font:I

.field public static FontFamilyFont_fontStyle:I

.field public static FontFamilyFont_fontVariationSettings:I

.field public static FontFamilyFont_fontWeight:I

.field public static FontFamilyFont_ttcIndex:I

.field public static FontFamily_fontProviderAuthority:I

.field public static FontFamily_fontProviderCerts:I

.field public static FontFamily_fontProviderFetchStrategy:I

.field public static FontFamily_fontProviderFetchTimeout:I

.field public static FontFamily_fontProviderPackage:I

.field public static FontFamily_fontProviderQuery:I

.field public static FontFamily_fontProviderSystemFontFamily:I

.field public static final GradientColor:[I

.field public static final GradientColorItem:[I

.field public static GradientColorItem_android_color:I

.field public static GradientColorItem_android_offset:I

.field public static GradientColor_android_centerColor:I

.field public static GradientColor_android_centerX:I

.field public static GradientColor_android_centerY:I

.field public static GradientColor_android_endColor:I

.field public static GradientColor_android_endX:I

.field public static GradientColor_android_endY:I

.field public static GradientColor_android_gradientRadius:I

.field public static GradientColor_android_startColor:I

.field public static GradientColor_android_startX:I

.field public static GradientColor_android_startY:I

.field public static GradientColor_android_tileMode:I

.field public static GradientColor_android_type:I


# direct methods
.method public static constructor <clinit>()V
    .locals 12

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/android/systemui/common/R$styleable;->Capability:[I

    const/4 v1, 0x0

    sput v1, Lcom/android/systemui/common/R$styleable;->Capability_queryPatterns:I

    const/4 v2, 0x1

    sput v2, Lcom/android/systemui/common/R$styleable;->Capability_shortcutMatchRequired:I

    const/4 v3, 0x5

    new-array v4, v3, [I

    fill-array-data v4, :array_1

    sput-object v4, Lcom/android/systemui/common/R$styleable;->ColorStateListItem:[I

    sput v1, Lcom/android/systemui/common/R$styleable;->ColorStateListItem_android_color:I

    sput v2, Lcom/android/systemui/common/R$styleable;->ColorStateListItem_android_alpha:I

    sput v0, Lcom/android/systemui/common/R$styleable;->ColorStateListItem_android_lStar:I

    const/4 v4, 0x3

    sput v4, Lcom/android/systemui/common/R$styleable;->ColorStateListItem_alpha:I

    const/4 v5, 0x4

    sput v5, Lcom/android/systemui/common/R$styleable;->ColorStateListItem_lStar:I

    const/4 v6, 0x7

    new-array v7, v6, [I

    fill-array-data v7, :array_2

    sput-object v7, Lcom/android/systemui/common/R$styleable;->FontFamily:[I

    sput v1, Lcom/android/systemui/common/R$styleable;->FontFamily_fontProviderAuthority:I

    sput v2, Lcom/android/systemui/common/R$styleable;->FontFamily_fontProviderCerts:I

    sput v0, Lcom/android/systemui/common/R$styleable;->FontFamily_fontProviderFetchStrategy:I

    sput v4, Lcom/android/systemui/common/R$styleable;->FontFamily_fontProviderFetchTimeout:I

    sput v5, Lcom/android/systemui/common/R$styleable;->FontFamily_fontProviderPackage:I

    sput v3, Lcom/android/systemui/common/R$styleable;->FontFamily_fontProviderQuery:I

    const/4 v7, 0x6

    sput v7, Lcom/android/systemui/common/R$styleable;->FontFamily_fontProviderSystemFontFamily:I

    const/16 v8, 0xa

    new-array v9, v8, [I

    fill-array-data v9, :array_3

    sput-object v9, Lcom/android/systemui/common/R$styleable;->FontFamilyFont:[I

    sput v1, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_android_font:I

    sput v2, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_android_fontWeight:I

    sput v0, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_android_fontStyle:I

    sput v4, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_android_ttcIndex:I

    sput v5, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_android_fontVariationSettings:I

    sput v3, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_font:I

    sput v7, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_fontStyle:I

    sput v6, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_fontVariationSettings:I

    const/16 v9, 0x8

    sput v9, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_fontWeight:I

    const/16 v10, 0x9

    sput v10, Lcom/android/systemui/common/R$styleable;->FontFamilyFont_ttcIndex:I

    const/16 v11, 0xc

    new-array v11, v11, [I

    fill-array-data v11, :array_4

    sput-object v11, Lcom/android/systemui/common/R$styleable;->GradientColor:[I

    sput v1, Lcom/android/systemui/common/R$styleable;->GradientColor_android_startColor:I

    sput v2, Lcom/android/systemui/common/R$styleable;->GradientColor_android_endColor:I

    sput v0, Lcom/android/systemui/common/R$styleable;->GradientColor_android_type:I

    sput v4, Lcom/android/systemui/common/R$styleable;->GradientColor_android_centerX:I

    sput v5, Lcom/android/systemui/common/R$styleable;->GradientColor_android_centerY:I

    sput v3, Lcom/android/systemui/common/R$styleable;->GradientColor_android_gradientRadius:I

    sput v7, Lcom/android/systemui/common/R$styleable;->GradientColor_android_tileMode:I

    sput v6, Lcom/android/systemui/common/R$styleable;->GradientColor_android_centerColor:I

    sput v9, Lcom/android/systemui/common/R$styleable;->GradientColor_android_startX:I

    sput v10, Lcom/android/systemui/common/R$styleable;->GradientColor_android_startY:I

    sput v8, Lcom/android/systemui/common/R$styleable;->GradientColor_android_endX:I

    const/16 v3, 0xb

    sput v3, Lcom/android/systemui/common/R$styleable;->GradientColor_android_endY:I

    new-array v0, v0, [I

    fill-array-data v0, :array_5

    sput-object v0, Lcom/android/systemui/common/R$styleable;->GradientColorItem:[I

    sput v1, Lcom/android/systemui/common/R$styleable;->GradientColorItem_android_color:I

    sput v2, Lcom/android/systemui/common/R$styleable;->GradientColorItem_android_offset:I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x10101a5
        0x101031f
        0x1010647
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x1010532
        0x1010533
        0x101053f
        0x101056f
        0x1010570
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x101019d
        0x101019e
        0x10101a1
        0x10101a2
        0x10101a3
        0x10101a4
        0x1010201
        0x101020b
        0x1010510
        0x1010511
        0x1010512
        0x1010513
    .end array-data

    :array_5
    .array-data 4
        0x10101a5
        0x1010514
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
