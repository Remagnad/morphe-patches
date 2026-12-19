.class public final synthetic Lcom/honeyspace/ui/common/quickoption/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lum/c;


# direct methods
.method public synthetic constructor <init>(ILum/c;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/c;->a:I

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/c;->b:Lum/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/quickoption/c;->a:I

    const-string v1, "$tmp0"

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/c;->b:Lum/c;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-object p0

    :pswitch_1
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-object p0

    :pswitch_2
    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->b(Ljava/lang/Object;Lum/c;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
