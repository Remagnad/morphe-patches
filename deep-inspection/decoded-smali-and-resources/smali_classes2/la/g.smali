.class public final Lla/g;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Landroid/view/View$DragShadowBuilder;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Landroid/view/View$DragShadowBuilder;I)V
    .locals 0

    iput p3, p0, Lla/g;->e:I

    iput-object p1, p0, Lla/g;->h:Landroid/view/View;

    iput-object p2, p0, Lla/g;->i:Landroid/view/View$DragShadowBuilder;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lla/g;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lla/g;->invoke()V

    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lla/g;->invoke()V

    return-object v0

    .line 3
    :goto_0
    invoke-virtual {p0}, Lla/g;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 3

    iget v0, p0, Lla/g;->e:I

    const/4 v1, 0x4

    iget-object v2, p0, Lla/g;->h:Landroid/view/View;

    iget-object p0, p0, Lla/g;->i:Landroid/view/View$DragShadowBuilder;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 4
    :pswitch_0
    invoke-virtual {v2, p0}, Landroid/view/View;->updateDragShadow(Landroid/view/View$DragShadowBuilder;)V

    .line 5
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 6
    :pswitch_1
    invoke-virtual {v2, p0}, Landroid/view/View;->updateDragShadow(Landroid/view/View$DragShadowBuilder;)V

    .line 7
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 8
    :goto_0
    invoke-virtual {v2, p0}, Landroid/view/View;->updateDragShadow(Landroid/view/View$DragShadowBuilder;)V

    .line 9
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
