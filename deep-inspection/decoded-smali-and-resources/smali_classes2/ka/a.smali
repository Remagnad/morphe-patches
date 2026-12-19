.class public final synthetic Lka/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lka/q;

.field public final synthetic i:Lha/e;


# direct methods
.method public synthetic constructor <init>(Lka/q;Lha/e;I)V
    .locals 0

    iput p3, p0, Lka/a;->e:I

    iput-object p1, p0, Lka/a;->h:Lka/q;

    iput-object p2, p0, Lka/a;->i:Lha/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 5

    const/4 v0, 0x0

    iget v1, p0, Lka/a;->e:I

    const-string v2, "appListLongClickAction"

    iget-object v3, p0, Lka/a;->i:Lha/e;

    iget-object p0, p0, Lka/a;->h:Lka/q;

    const-string v4, "this$0"

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$appItem"

    invoke-static {v3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lka/q;->t:Lla/b;

    if-eqz p0, :cond_0

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1, v3}, Lla/b;->a(Landroid/view/View;Lha/e;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :goto_0
    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$appListItem"

    invoke-static {v3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lka/q;->t:Lla/b;

    if-eqz p0, :cond_1

    const-string v0, "icon"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1, v3}, Lla/b;->a(Landroid/view/View;Lha/e;)Z

    move-result p0

    return p0

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
