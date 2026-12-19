.class public abstract Lhk/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/graphics/Rect;

.field public static final b:Landroid/graphics/Rect;

.field public static final c:Landroid/graphics/Rect;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lhk/p;->a:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lhk/p;->b:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lhk/p;->c:Landroid/graphics/Rect;

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 8

    sget-object v0, Lzn/a;->u:Lbk/a;

    if-nez v0, :cond_0

    new-instance v0, Lbk/a;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lbk/a;-><init>(I)V

    sput-object v0, Lzn/a;->u:Lbk/a;

    :cond_0
    sget-object v0, Lzn/a;->u:Lbk/a;

    invoke-static {}, Ltm/a;->A()Lbk/b;

    move-result-object v1

    const-string v2, "getDisplay"

    invoke-virtual {v1, p0, v2}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    check-cast p0, Landroid/view/Display;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    sget-object v1, Lzn/a;->v:Lbk/a;

    const/16 v2, 0xe

    if-nez v1, :cond_2

    new-instance v1, Lbk/a;

    invoke-direct {v1, v2}, Lbk/a;-><init>(I)V

    sput-object v1, Lzn/a;->v:Lbk/a;

    :cond_2
    sget-object v1, Lzn/a;->v:Lbk/a;

    invoke-virtual {v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->createInstance()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "android.view.DisplayInfo"

    invoke-virtual {v0, v3}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->loadClassIfNeeded(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v1, v3, v6

    const-string v4, "getDisplayInfo"

    invoke-virtual {v0, p0, v4, v5, v3}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lzn/a;->v:Lbk/a;

    if-nez p0, :cond_3

    new-instance p0, Lbk/a;

    invoke-direct {p0, v2}, Lbk/a;-><init>(I)V

    sput-object p0, Lzn/a;->v:Lbk/a;

    :cond_3
    sget-object p0, Lzn/a;->v:Lbk/a;

    const-string v0, "displayCutout"

    invoke-virtual {p0, v1, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getNormalValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/DisplayCutout;

    sget-object v0, Lhk/p;->c:Landroid/graphics/Rect;

    sget-object v1, Lhk/p;->b:Landroid/graphics/Rect;

    sget-object v2, Lhk/p;->a:Landroid/graphics/Rect;

    if-eqz p0, :cond_4

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v5

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v6

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v7

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v2, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getBoundingRectRight()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getBoundingRectLeft()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_1

    :cond_4
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v2, p0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, p0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, p0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    :goto_1
    return-void
.end method
