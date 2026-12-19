.class public final Ljn/k0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lgn/b;

.field public final synthetic i:Lgn/b;


# direct methods
.method public synthetic constructor <init>(Lgn/b;Lgn/b;I)V
    .locals 0

    iput p3, p0, Ljn/k0;->e:I

    iput-object p1, p0, Ljn/k0;->h:Lgn/b;

    iput-object p2, p0, Ljn/k0;->i:Lgn/b;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lhn/a;)V
    .locals 3

    iget v0, p0, Ljn/k0;->e:I

    iget-object v1, p0, Ljn/k0;->i:Lgn/b;

    iget-object p0, p0, Ljn/k0;->h:Lgn/b;

    const-string v2, "$receiver"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    const-string p0, "value"

    invoke-interface {v1}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    return-void

    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "first"

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    const-string p0, "second"

    invoke-interface {v1}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ljn/k0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lhn/a;

    invoke-virtual {p0, p1}, Ljn/k0;->a(Lhn/a;)V

    return-object v0

    :goto_0
    check-cast p1, Lhn/a;

    invoke-virtual {p0, p1}, Ljn/k0;->a(Lhn/a;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
