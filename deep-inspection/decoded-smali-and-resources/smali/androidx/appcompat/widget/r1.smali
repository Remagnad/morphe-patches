.class public final Landroidx/appcompat/widget/r1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/appcompat/widget/y1;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/widget/y1;I)V
    .locals 0

    iput p2, p0, Landroidx/appcompat/widget/r1;->e:I

    iput-object p1, p0, Landroidx/appcompat/widget/r1;->h:Landroidx/appcompat/widget/y1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Landroidx/appcompat/widget/r1;->e:I

    iget-object p0, p0, Landroidx/appcompat/widget/r1;->h:Landroidx/appcompat/widget/y1;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/l1;->setListSelectionHidden(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void

    :goto_0
    iget-object v0, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    if-eqz v0, :cond_1

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getCount()I

    move-result v0

    iget-object v1, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget v1, p0, Landroidx/appcompat/widget/y1;->q:I

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->q()V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
