.class public final Lg1/r;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# static fields
.field public static final h:Lg1/r;

.field public static final i:Lg1/r;

.field public static final j:Lg1/r;

.field public static final k:Lg1/r;

.field public static final l:Lg1/r;

.field public static final m:Lg1/r;

.field public static final n:Lg1/r;

.field public static final o:Lg1/r;

.field public static final p:Lg1/r;


# instance fields
.field public final synthetic e:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lg1/r;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->h:Lg1/r;

    new-instance v0, Lg1/r;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->i:Lg1/r;

    new-instance v0, Lg1/r;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->j:Lg1/r;

    new-instance v0, Lg1/r;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->k:Lg1/r;

    new-instance v0, Lg1/r;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->l:Lg1/r;

    new-instance v0, Lg1/r;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->m:Lg1/r;

    new-instance v0, Lg1/r;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->n:Lg1/r;

    new-instance v0, Lg1/r;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->o:Lg1/r;

    new-instance v0, Lg1/r;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lg1/r;-><init>(I)V

    sput-object v0, Lg1/r;->p:Lg1/r;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lg1/r;->e:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lha/e;Lha/e;)Ljava/lang/Boolean;
    .locals 4

    iget p0, p0, Lg1/r;->e:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "adapterItem"

    const-string v3, "viewItem"

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const-string p0, "<anonymous parameter 0>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "<anonymous parameter 1>"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :pswitch_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p0

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p0

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    if-ne p0, p1, :cond_1

    goto :goto_2

    :cond_1
    move v0, v1

    :goto_2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lg1/r;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object v0

    :pswitch_1
    check-cast p1, Lcd/e;

    check-cast p2, Lcd/e;

    iget-object p0, p1, Lcd/e;->a:Lcd/f;

    iget p0, p0, Lcd/f;->m:I

    iget-object p1, p2, Lcd/e;->a:Lcd/f;

    iget p1, p1, Lcd/f;->m:I

    invoke-static {p0, p1}, Lgi/k;->o(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object v0

    :pswitch_3
    check-cast p1, Lha/e;

    check-cast p2, Lha/e;

    invoke-virtual {p0, p1, p2}, Lg1/r;->a(Lha/e;Lha/e;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_4
    check-cast p1, Lha/e;

    check-cast p2, Lha/e;

    invoke-virtual {p0, p1, p2}, Lg1/r;->a(Lha/e;Lha/e;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_5
    check-cast p1, Lha/e;

    check-cast p2, Lha/e;

    invoke-virtual {p0, p1, p2}, Lg1/r;->a(Lha/e;Lha/e;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_6
    check-cast p2, Landroid/view/View;

    const-string p0, "<anonymous parameter 1>"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :pswitch_7
    check-cast p1, Lg1/p;

    check-cast p2, Ljava/lang/Throwable;

    const-string p0, "msg"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p0, p1, Lg1/o;

    if-eqz p0, :cond_1

    check-cast p1, Lg1/o;

    if-nez p2, :cond_0

    new-instance p2, Ljava/util/concurrent/CancellationException;

    const-string p0, "DataStore scope was cancelled before updateData could complete"

    invoke-direct {p2, p0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    :cond_0
    iget-object p0, p1, Lg1/o;->b:Lkotlinx/coroutines/CompletableDeferred;

    invoke-interface {p0, p2}, Lkotlinx/coroutines/CompletableDeferred;->completeExceptionally(Ljava/lang/Throwable;)Z

    :cond_1
    return-object v0

    :goto_0
    check-cast p1, Lui/i;

    check-cast p2, Lui/i;

    const-string p0, "old"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "new"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p1, Lui/i;->g:Ljava/lang/String;

    iget-object v0, p2, Lui/i;->g:Ljava/lang/String;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    iget p0, p1, Lui/i;->h:I

    iget v0, p2, Lui/i;->h:I

    if-ne p0, v0, :cond_2

    iget p0, p1, Lui/i;->i:I

    iget p1, p2, Lui/i;->i:I

    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
