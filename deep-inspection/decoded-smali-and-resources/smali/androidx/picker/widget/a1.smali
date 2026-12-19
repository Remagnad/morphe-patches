.class public final Landroidx/picker/widget/a1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/h;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/a1;->e:I

    iput-object p2, p0, Landroidx/picker/widget/a1;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    iget p1, p0, Landroidx/picker/widget/a1;->e:I

    const/4 p2, 0x1

    const/4 p3, 0x0

    iget-object p0, p0, Landroidx/picker/widget/a1;->h:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/picker/widget/e1;

    iput-boolean p3, p0, Landroidx/picker/widget/e1;->S0:Z

    iget-object p1, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    invoke-virtual {p1, p2}, Landroid/widget/OverScroller;->forceFinished(Z)V

    invoke-virtual {p0, p2}, Landroidx/picker/widget/e1;->o0(Z)V

    return-void

    :goto_0
    check-cast p0, Landroidx/picker/widget/t1;

    iput-boolean p3, p0, Landroidx/picker/widget/t1;->G0:Z

    iget-object p1, p0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    invoke-virtual {p1, p2}, Landroid/widget/OverScroller;->forceFinished(Z)V

    invoke-virtual {p0, p2}, Landroidx/picker/widget/t1;->N(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
