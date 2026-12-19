.class public final Lcom/samsung/android/honeyboard/plugins/R$styleable;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/honeyboard/plugins/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final BeeAttr:[I

.field public static final BeeAttr_beeCategory:I = 0x0

.field public static final BeeAttr_beeDescription:I = 0x1

.field public static final BeeAttr_beeExistPrivacyPolicy:I = 0x2

.field public static final BeeAttr_beeIcon:I = 0x3

.field public static final BeeAttr_beeId:I = 0x4

.field public static final BeeAttr_beeIgnoreTint:I = 0x5

.field public static final BeeAttr_beeInitialPosition:I = 0x6

.field public static final BeeAttr_beeLabel:I = 0x7

.field public static final BeeAttr_beeSearchSuggestionType:I = 0x8

.field public static final BeeAttr_beeSelectedIcon:I = 0x9

.field public static final BeeAttr_beeUseExpandView:I = 0xa

.field public static final BeeAttr_beeUseNetwork:I = 0xb

.field public static final BeeAttr_expressionType:I = 0xc

.field public static final BeeAttr_needBackspace:I = 0xd

.field public static final BeeAttr_shortcutAction:I = 0xe

.field public static final HerbAttr:[I

.field public static final HerbAttr_herbCountry:I = 0x0

.field public static final HerbAttr_herbDefaultValue:I = 0x1

.field public static final HerbAttr_herbDescription:I = 0x2

.field public static final HerbAttr_herbDevice:I = 0x3

.field public static final HerbAttr_herbIntArray:I = 0x4

.field public static final HerbAttr_herbKey:I = 0x5

.field public static final HerbAttr_herbMax:I = 0x6

.field public static final HerbAttr_herbMin:I = 0x7

.field public static final HerbAttr_herbPropertyType:I = 0x8

.field public static final HerbAttr_herbStringArray:I = 0x9

.field public static final HerbAttr_herbStyle:I = 0xa

.field public static final HerbAttr_herbSummary:I = 0xb

.field public static final HerbAttr_herbTitle:I = 0xc


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xf

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/samsung/android/honeyboard/plugins/R$styleable;->BeeAttr:[I

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/samsung/android/honeyboard/plugins/R$styleable;->HerbAttr:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f04006a
        0x7f04006b
        0x7f04006c
        0x7f04006d
        0x7f04006e
        0x7f04006f
        0x7f040070
        0x7f040071
        0x7f040072
        0x7f040073
        0x7f040074
        0x7f040075
        0x7f0401fa
        0x7f0403d9
        0x7f0404ab
    .end array-data

    :array_1
    .array-data 4
        0x7f040258
        0x7f040259
        0x7f04025a
        0x7f04025b
        0x7f04025c
        0x7f04025d
        0x7f04025e
        0x7f04025f
        0x7f040260
        0x7f040261
        0x7f040262
        0x7f040263
        0x7f040264
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
