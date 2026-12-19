.class public final synthetic Lba/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lba/e;


# direct methods
.method public synthetic constructor <init>(Lba/e;I)V
    .locals 0

    iput p2, p0, Lba/b;->e:I

    iput-object p1, p0, Lba/b;->h:Lba/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget p1, p0, Lba/b;->e:I

    iget-object p0, p0, Lba/b;->h:Lba/e;

    const-string v0, "this$0"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lba/e;->d(Z)Z

    return-void

    :goto_0
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lba/e;->g:Lr9/h;

    const/4 p1, 0x0

    if-eqz p0, :cond_2

    iget-object p0, p0, Lr9/h;->e:Lr9/n;

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lr9/n;->g()Le9/d;

    move-result-object v0

    iget-object v0, v0, Le9/d;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    invoke-virtual {p0}, Lr9/n;->g()Le9/d;

    move-result-object p0

    iput-object p1, p0, Le9/d;->a:Ljava/lang/Runnable;

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lr9/n;->m()Z

    :goto_1
    return-void

    :cond_2
    const-string p0, "privacyCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
