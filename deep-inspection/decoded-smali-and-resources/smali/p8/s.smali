.class public final synthetic Lp8/s;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILp8/w;)V
    .locals 13

    iput p1, p0, Lp8/s;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v2, 0x0

    const-class v4, Lp8/w;

    const-string v5, "getPlugInScope"

    const-string v6, "getPlugInScope()Lkotlinx/coroutines/CoroutineScope;"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x0

    const-class v10, Lp8/w;

    const-string v11, "getCurrentPreferenceDataSource"

    const-string v12, "getCurrentPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x0

    const-class v3, Lp8/w;

    const-string v4, "getPlugInScope"

    const-string v5, "getPlugInScope()Lkotlinx/coroutines/CoroutineScope;"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lp8/s;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    packed-switch v0, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lp8/w;

    iget-object p0, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    goto :goto_1

    :goto_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lp8/w;

    iget-object p0, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    :goto_1
    return-object p0

    :pswitch_2
    packed-switch v0, :pswitch_data_2

    goto :goto_2

    :pswitch_3
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lp8/w;

    iget-object p0, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    goto :goto_3

    :goto_2
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lp8/w;

    iget-object p0, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    :goto_3
    return-object p0

    :goto_4
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lp8/w;

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_3
    .end packed-switch
.end method
