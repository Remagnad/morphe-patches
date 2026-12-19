.class public final Lxb/o;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lxb/m0;


# direct methods
.method public synthetic constructor <init>(Lxb/m0;I)V
    .locals 0

    iput p2, p0, Lxb/o;->e:I

    iput-object p1, p0, Lxb/o;->h:Lxb/m0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 2

    iget v0, p0, Lxb/o;->e:I

    iget-object p0, p0, Lxb/o;->h:Lxb/m0;

    const-string v1, "honeyState"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lxb/m0;->m(Lxb/m0;Lcom/honeyspace/sdk/HoneyState;)V

    return-void

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lxb/m0;->m(Lxb/m0;Lcom/honeyspace/sdk/HoneyState;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lxb/o;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0, p1}, Lxb/o;->a(Lcom/honeyspace/sdk/HoneyState;)V

    return-object v0

    :goto_0
    check-cast p1, Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0, p1}, Lxb/o;->a(Lcom/honeyspace/sdk/HoneyState;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
