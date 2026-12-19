.class public final Landroidx/appcompat/widget/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/ActionBarContextView;Lj/c;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/widget/d;->e:I

    .line 4
    iput-object p1, p0, Landroidx/appcompat/widget/d;->i:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroidx/appcompat/widget/s4;)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Landroidx/appcompat/widget/d;->e:I

    .line 2
    iput-object p1, p0, Landroidx/appcompat/widget/d;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Lk/a;

    iget-object v1, p1, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object p1, p1, Landroidx/appcompat/widget/s4;->h:Ljava/lang/CharSequence;

    invoke-direct {v0, v1, p1}, Lk/a;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    iput-object v0, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lel/d;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Landroidx/appcompat/widget/d;->e:I

    .line 5
    iput-object p1, p0, Landroidx/appcompat/widget/d;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lel/d;I)V
    .locals 0

    .line 1
    const/4 p2, 0x2

    iput p2, p0, Landroidx/appcompat/widget/d;->e:I

    invoke-direct {p0, p1}, Landroidx/appcompat/widget/d;-><init>(Lel/d;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget p1, p0, Landroidx/appcompat/widget/d;->e:I

    iget-object v0, p0, Landroidx/appcompat/widget/d;->i:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v0, Landroidx/appcompat/widget/s4;

    iget-object p1, v0, Landroidx/appcompat/widget/s4;->k:Landroid/view/Window$Callback;

    if-eqz p1, :cond_0

    iget-boolean v0, v0, Landroidx/appcompat/widget/s4;->l:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    check-cast p0, Lk/a;

    const/4 v0, 0x0

    invoke-interface {p1, v0, p0}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    :cond_0
    return-void

    :pswitch_1
    iget-object p0, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    check-cast p0, Lj/c;

    invoke-virtual {p0}, Lj/c;->a()V

    return-void

    :goto_0
    iget-object p1, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    check-cast p1, Landroid/app/PendingIntent;

    const-string v1, "Edge.PanelDescriptionView"

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "onClick : "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v0, Lel/d;

    iget-object v2, v0, Lel/d;->q:Lcl/d;

    invoke-virtual {v2}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " launchOnclick "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    check-cast v2, Landroid/app/PendingIntent;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p0, p0, Landroidx/appcompat/widget/d;->h:Ljava/lang/Object;

    check-cast p0, Landroid/app/PendingIntent;

    invoke-static {p0, p1}, Lhi/a;->u0(Landroid/app/PendingIntent;Landroid/content/Context;)V

    goto :goto_1

    :cond_1
    const-string p0, "onClick : PendingIntent is null"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
