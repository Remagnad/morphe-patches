.class public final synthetic Ltf/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ltf/d;


# direct methods
.method public synthetic constructor <init>(Ltf/d;I)V
    .locals 0

    iput p2, p0, Ltf/c;->a:I

    iput-object p1, p0, Ltf/c;->b:Ltf/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 13

    iget v0, p0, Ltf/c;->a:I

    const-string v1, "details"

    iget-object p0, p0, Ltf/c;->b:Ltf/d;

    const-string v2, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ltf/a;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v3

    iget-object v4, p0, Ltf/d;->e:Landroid/content/Context;

    const-string v5, "500"

    const-string v6, "5119"

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x38

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :goto_0
    check-cast p1, Ltf/a;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v0, 0x0

    aget-object p1, p1, v0

    const-string v0, "null cannot be cast to non-null type kotlin.String"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, p1

    check-cast v7, Ljava/lang/String;

    invoke-virtual {p0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Ltf/d;->e:Landroid/content/Context;

    const-string v3, "500"

    const-string v4, "5120"

    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x28

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
