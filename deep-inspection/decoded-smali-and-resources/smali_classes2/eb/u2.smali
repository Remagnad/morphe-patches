.class public final Leb/u2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lhb/i0;

.field public final synthetic h:Leb/w2;


# direct methods
.method public constructor <init>(Lhb/i0;Leb/w2;)V
    .locals 0

    iput-object p1, p0, Leb/u2;->e:Lhb/i0;

    iput-object p2, p0, Leb/u2;->h:Leb/w2;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Leb/u2;->e:Lhb/i0;

    invoke-virtual {v1}, Lhb/i0;->L0()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v0, v0, Leb/u2;->h:Leb/w2;

    iget-object v2, v0, Leb/w2;->j:Lhb/i0;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    iget v2, v2, Lhb/i0;->P:I

    const/4 v4, 0x7

    if-ne v2, v4, :cond_2

    iget-object v5, v0, Leb/w2;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz v5, :cond_0

    sget-object v6, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1fa

    const/16 v17, 0x0

    invoke-static/range {v5 .. v17}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string v0, "honeyScreenManager"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1
    const-string v0, "folderViewModel"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    invoke-virtual {v1}, Lhb/i0;->x0()V

    :goto_0
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
