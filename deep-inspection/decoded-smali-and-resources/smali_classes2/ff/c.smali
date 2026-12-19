.class public final Lff/c;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lff/d;


# direct methods
.method public synthetic constructor <init>(Lff/d;I)V
    .locals 0

    iput p2, p0, Lff/c;->e:I

    iput-object p1, p0, Lff/c;->h:Lff/d;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lff/c;->e:I

    iget-object p0, p0, Lff/c;->h:Lff/d;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object v0, p0, Lff/d;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    iget-object p0, p0, Lff/d;->a:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    :pswitch_1
    iget-boolean v0, p0, Lff/d;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lff/d;->c:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object p0, p0, Lff/d;->a:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lff/d;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :goto_1
    new-instance v0, Landroid/graphics/Point;

    iget v1, p0, Lff/d;->g:I

    iget-object v2, p0, Lff/d;->i:Lff/a;

    iget v3, v2, Lff/a;->e:I

    iget v3, v2, Lff/a;->G:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v1, v3

    iget v3, v2, Lff/a;->H:I

    iget p0, p0, Lff/d;->f:I

    sub-int/2addr p0, v3

    iget v3, v2, Lff/a;->I:I

    sub-int/2addr p0, v3

    iget-object v3, v2, Lff/b;->d:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    sub-int/2addr p0, v3

    iget v3, v2, Lff/a;->J:I

    sub-int/2addr p0, v3

    iget v2, v2, Lff/a;->K:I

    sub-int/2addr p0, v2

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
