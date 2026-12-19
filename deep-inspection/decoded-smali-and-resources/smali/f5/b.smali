.class public final Lf5/b;
.super Lcom/android/internal/protolog/BaseProtoLogImpl;
.source "SourceFile"


# static fields
.field public static a:Lf5/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lf5/a;->values()[Lf5/a;

    move-result-object v0

    invoke-static {v0}, Lf5/b;->addLogGroupEnum([Ls4/IProtoLogGroup;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wmtrace/shell_log.winscope"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lr4/ProtoLogViewerConfigReader;

    invoke-direct {v1}, Lr4/ProtoLogViewerConfigReader;-><init>()V

    const-string v2, "/system_ext/etc/wmshell.protolog.json.gz"

    const/high16 v3, 0x100000

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/android/internal/protolog/BaseProtoLogImpl;-><init>(Ljava/io/File;Ljava/lang/String;ILr4/ProtoLogViewerConfigReader;)V

    return-void
.end method

.method public static a(Ls4/IProtoLogGroup;)Z
    .locals 1

    check-cast p0, Lf5/a;

    iget-boolean p0, p0, Lf5/a;->e:Z

    if-nez p0, :cond_2

    const-class p0, Lf5/b;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lf5/b;->a:Lf5/b;

    if-nez v0, :cond_0

    new-instance v0, Lf5/b;

    invoke-direct {v0}, Lf5/b;-><init>()V

    sput-object v0, Lf5/b;->a:Lf5/b;

    :cond_0
    sget-object v0, Lf5/b;->a:Lf5/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    invoke-virtual {v0}, Lf5/b;->isProtoEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
