.class public final synthetic Lak/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .locals 0

    iput p2, p0, Lak/a;->e:I

    iput-object p1, p0, Lak/a;->h:Landroid/content/Context;

    iput-object p3, p0, Lak/a;->i:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lak/a;->e:I

    iget-object v1, p0, Lak/a;->i:Ljava/lang/String;

    iget-object p0, p0, Lak/a;->h:Landroid/content/Context;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Edge.HandleSettingUtils"

    invoke-static {p0, v0, v1}, Loc/a;->D(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
