.class public final synthetic Lcom/honeyspace/ui/common/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lum/e;


# direct methods
.method public synthetic constructor <init>(Lum/e;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/ui/common/f;->a:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/f;->b:Lum/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/f;->a:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/f;->b:Lum/e;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser;->a(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :pswitch_1
    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/InstallSessionHelper;->a(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :goto_0
    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
