.class public final Lq/b;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/f;


# static fields
.field public static final h:Lq/b;

.field public static final i:Lq/b;

.field public static final j:Lq/b;

.field public static final k:Lq/b;


# instance fields
.field public final synthetic e:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lq/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lq/b;-><init>(I)V

    sput-object v0, Lq/b;->h:Lq/b;

    new-instance v0, Lq/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lq/b;-><init>(I)V

    sput-object v0, Lq/b;->i:Lq/b;

    new-instance v0, Lq/b;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lq/b;-><init>(I)V

    sput-object v0, Lq/b;->j:Lq/b;

    new-instance v0, Lq/b;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lq/b;-><init>(I)V

    sput-object v0, Lq/b;->k:Lq/b;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lq/b;->e:I

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    const/4 v0, 0x0

    iget p0, p0, Lq/b;->e:I

    const-string v1, "slots"

    const-string v2, "$noName_0"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    throw v0

    :pswitch_1
    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    throw v0

    :goto_0
    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    const/4 v1, 0x0

    iget v2, p0, Lq/b;->e:I

    const-string v3, "<anonymous parameter 0>"

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    return-object v0

    :pswitch_1
    check-cast p1, Landroid/os/Message;

    check-cast p2, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    check-cast p3, Landroid/view/View;

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "<anonymous parameter 1>"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "<anonymous parameter 2>"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :pswitch_2
    check-cast p1, Landroid/content/Context;

    check-cast p2, Landroid/content/Intent;

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :pswitch_3
    invoke-static {p1}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {p2}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {p3}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lq/b;->a()V

    throw v1

    :pswitch_4
    invoke-static {p1}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {p2}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {p3}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lq/b;->a()V

    throw v1

    :pswitch_5
    invoke-static {p1}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {p2}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {p3}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lq/b;->a()V

    throw v1

    :goto_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    check-cast p3, Lum/a;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
