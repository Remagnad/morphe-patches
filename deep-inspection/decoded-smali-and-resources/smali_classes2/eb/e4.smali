.class public final Leb/e4;
.super Lr2/b;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lj/f;Leb/q1;I[I)V
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lr2/b;-><init>(Landroid/content/Context;Lr2/a;I[IZ)V

    return-void
.end method


# virtual methods
.method public final show()V
    .locals 2

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    new-instance v1, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;-><init>()V

    invoke-virtual {v1}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;->getTypeEdgeOverlay()I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method
