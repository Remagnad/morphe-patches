.class public final Landroidx/dynamicanimation/animation/c;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final i:Landroid/view/Choreographer;

.field public final j:Landroidx/dynamicanimation/animation/b;


# direct methods
.method public constructor <init>(Lj4/c;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lw0/h;-><init>(ILjava/lang/Object;)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iput-object p1, p0, Landroidx/dynamicanimation/animation/c;->i:Landroid/view/Choreographer;

    new-instance p1, Landroidx/dynamicanimation/animation/b;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p0}, Landroidx/dynamicanimation/animation/b;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Landroidx/dynamicanimation/animation/c;->j:Landroidx/dynamicanimation/animation/b;

    return-void
.end method


# virtual methods
.method public final n()V
    .locals 1

    iget-object v0, p0, Landroidx/dynamicanimation/animation/c;->j:Landroidx/dynamicanimation/animation/b;

    iget-object p0, p0, Landroidx/dynamicanimation/animation/c;->i:Landroid/view/Choreographer;

    invoke-virtual {p0, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method
