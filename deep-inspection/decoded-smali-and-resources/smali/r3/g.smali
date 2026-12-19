.class public final Lr3/g;
.super Lr3/s;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lr3/g;->e:I

    iput-object p2, p0, Lr3/g;->i:Ljava/lang/Object;

    iput-object p3, p0, Lr3/g;->h:Ljava/lang/Object;

    invoke-direct {p0}, Lr3/s;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Lr3/r;)V
    .locals 2

    iget v0, p0, Lr3/g;->e:I

    iget-object v1, p0, Lr3/g;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Landroidx/collection/b;

    iget-object v0, p0, Lr3/g;->i:Ljava/lang/Object;

    check-cast v0, Lr3/t;

    iget-object v0, v0, Lr3/t;->h:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1, p0}, Lr3/r;->w(Lr3/q;)V

    return-void

    :pswitch_1
    check-cast v1, Landroid/view/View;

    sget-object v0, Lr3/y;->a:Landroidx/appcompat/widget/d4;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0}, Landroid/view/View;->setTransitionAlpha(F)V

    invoke-virtual {p1, p0}, Lr3/r;->w(Lr3/q;)V

    return-void

    :goto_0
    check-cast v1, Lr3/r;

    invoke-virtual {v1}, Lr3/r;->z()V

    invoke-virtual {p1, p0}, Lr3/r;->w(Lr3/q;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
