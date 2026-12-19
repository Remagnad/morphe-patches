.class public final Lbh/c;
.super Lbh/f;
.source "SourceFile"


# static fields
.field public static final synthetic c:I


# instance fields
.field public b:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Lbh/f;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbh/c;->b:Ljava/util/List;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v3, "backupPrepare"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v3, 0x1

    invoke-direct {v1, p0, v3}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v4, "getKeyAndDate"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v4, 0x2

    invoke-direct {v1, p0, v4}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v4, "backup"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v4, 0x3

    invoke-direct {v1, p0, v4}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v4, "backupComplete"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v4, 0x4

    invoke-direct {v1, p0, v4}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v4, "restorePrepare"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v4, 0x5

    invoke-direct {v1, p0, v4}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v4, "restore"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v4, 0x6

    invoke-direct {v1, p0, v4}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v4, "downloadComplete"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/a;

    invoke-direct {v1, p0, v3}, Lbh/a;-><init>(Lbh/f;I)V

    const-string v3, "restoreFile"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/b;

    const/4 v3, 0x7

    invoke-direct {v1, p0, v3}, Lbh/b;-><init>(Lbh/c;I)V

    const-string v3, "restoreComplete"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lbh/f;->a:Ljava/util/HashMap;

    new-instance v1, Lbh/a;

    invoke-direct {v1, p0, v2}, Lbh/a;-><init>(Lbh/f;I)V

    const-string p0, "requestCancel"

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
