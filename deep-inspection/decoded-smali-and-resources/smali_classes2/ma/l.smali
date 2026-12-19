.class public final Lma/l;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;I)V
    .locals 0

    iput p2, p0, Lma/l;->e:I

    iput-object p1, p0, Lma/l;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lha/e;)V
    .locals 3

    iget v0, p0, Lma/l;->e:I

    const-string v1, "package removed"

    iget-object p0, p0, Lma/l;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const-string v2, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    check-cast p0, Lfa/q;

    invoke-virtual {p0, p1, v1}, Lfa/q;->e(Lha/e;Ljava/lang/String;)V

    return-void

    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    check-cast p0, Lfa/q;

    invoke-virtual {p0, p1, v1}, Lfa/q;->e(Lha/e;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    const-string v0, "remove from app"

    check-cast p0, Lfa/q;

    invoke-virtual {p0, p1, v0}, Lfa/q;->e(Lha/e;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget-object v1, p0, Lma/l;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget v2, p0, Lma/l;->e:I

    packed-switch v2, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    packed-switch v2, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    invoke-static {v1, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;I)V

    goto :goto_1

    :goto_0
    invoke-static {v1, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;I)V

    :goto_1
    return-object v0

    :pswitch_2
    check-cast p1, Lha/e;

    invoke-virtual {p0, p1}, Lma/l;->a(Lha/e;)V

    return-object v0

    :pswitch_3
    check-cast p1, Lha/e;

    invoke-virtual {p0, p1}, Lma/l;->a(Lha/e;)V

    return-object v0

    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    packed-switch v2, :pswitch_data_2

    goto :goto_2

    :pswitch_5
    invoke-static {v1, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;I)V

    goto :goto_3

    :goto_2
    invoke-static {v1, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;I)V

    :goto_3
    return-object v0

    :goto_4
    check-cast p1, Lha/e;

    invoke-virtual {p0, p1}, Lma/l;->a(Lha/e;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_5
    .end packed-switch
.end method
