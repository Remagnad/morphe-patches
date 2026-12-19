.class public abstract enum Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LayoutType"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$HORIZONTAL;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_BOTTOM;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_LEFT;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_RIGHT;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_TOP;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$VERTICAL;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

.field public static final enum HORIZONTAL:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

.field public static final enum TRIPLE_BOTTOM:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

.field public static final enum TRIPLE_LEFT:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

.field public static final enum TRIPLE_RIGHT:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

.field public static final enum TRIPLE_TOP:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

.field public static final enum VERTICAL:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;
    .locals 3

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->HORIZONTAL:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->VERTICAL:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_LEFT:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_TOP:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_RIGHT:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_BOTTOM:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$HORIZONTAL;

    const-string v1, "HORIZONTAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$HORIZONTAL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->HORIZONTAL:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$VERTICAL;

    const-string v1, "VERTICAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$VERTICAL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->VERTICAL:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_LEFT;

    const-string v1, "TRIPLE_LEFT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_LEFT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_LEFT:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_TOP;

    const-string v1, "TRIPLE_TOP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_TOP;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_TOP:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_RIGHT;

    const-string v1, "TRIPLE_RIGHT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_RIGHT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_RIGHT:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_BOTTOM;

    const-string v1, "TRIPLE_BOTTOM"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_BOTTOM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->TRIPLE_BOTTOM:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->$values()[Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->$VALUES:[Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->$VALUES:[Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    return-object v0
.end method


# virtual methods
.method public final drawChild(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFI)V
    .locals 1

    const-string p0, "canvas"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    return-void

    :cond_0
    instance-of p0, p2, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz p0, :cond_1

    move-object p0, p2

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/BitmapDrawable;->setAntiAlias(Z)V

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 p0, 0x0

    invoke-virtual {p2, p0, p0, p5, p5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public abstract drawIcons(Landroid/graphics/Canvas;Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract getBackgroundId(Z)I
.end method

.method public getChildIconCount()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method
