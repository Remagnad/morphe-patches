.class public final Lw8/d0;
.super Lf3/c0;
.source "SourceFile"


# instance fields
.field public final synthetic a:Loc/a;

.field public final synthetic b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Loc/a;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lw8/d0;->a:Loc/a;

    iput-object p2, p0, Lw8/d0;->b:Landroid/content/Context;

    invoke-direct {p0}, Lf3/c0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ll3/c;)V
    .locals 4

    iget-object v0, p0, Lw8/d0;->b:Landroid/content/Context;

    iget-object p0, p0, Lw8/d0;->a:Loc/a;

    const-string v1, "Space"

    :try_start_0
    invoke-virtual {p1}, Ll3/c;->d()V

    const-string v2, "OneUI"

    sget-object v3, Lcom/honeyspace/common/di/HoneySpaceType;->ONE_UI_HOME_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v2, v3}, Loc/a;->q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, p0}, Ll3/c;->F(Ljava/lang/String;ILandroid/content/ContentValues;)J

    const-string p0, "Dex"

    sget-object v3, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, p0, v3}, Loc/a;->q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object p0

    invoke-virtual {p1, v1, v2, p0}, Ll3/c;->F(Ljava/lang/String;ILandroid/content/ContentValues;)J

    const-string p0, "HomeOnly"

    sget-object v3, Lcom/honeyspace/common/di/HoneySpaceType;->HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, p0, v3}, Loc/a;->q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object p0

    invoke-virtual {p1, v1, v2, p0}, Ll3/c;->F(Ljava/lang/String;ILandroid/content/ContentValues;)J

    const-string p0, "Easy"

    sget-object v3, Lcom/honeyspace/common/di/HoneySpaceType;->EASY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, p0, v3}, Loc/a;->q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object p0

    invoke-virtual {p1, v1, v2, p0}, Ll3/c;->F(Ljava/lang/String;ILandroid/content/ContentValues;)J

    invoke-virtual {p1}, Ll3/c;->y()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p1}, Ll3/c;->H()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Ll3/c;->H()V

    throw p0
.end method
