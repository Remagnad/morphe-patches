.class public final Lg9/w2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lc9/w0;


# direct methods
.method public synthetic constructor <init>(Lc9/w0;I)V
    .locals 0

    iput p2, p0, Lg9/w2;->e:I

    iput-object p1, p0, Lg9/w2;->h:Lc9/w0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lg9/w2;->e:I

    iget-object p0, p0, Lg9/w2;->h:Lc9/w0;

    const-string v1, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lc9/w;

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lc9/w;->m:Ljava/lang/String;

    iget-object p0, p0, Lc9/w0;->b:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    xor-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, Landroid/view/View;

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Li9/c;->e:Li9/c;

    iget-object v0, p0, Lc9/w0;->a:Ljava/lang/String;

    iget-object v1, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "306"

    invoke-static {p1, v1, v0}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, p0, Lc9/w0;->m:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
