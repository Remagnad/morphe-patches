.class public final synthetic Lcom/honeyspace/common/log/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ljava/lang/String;

.field public final synthetic h:Ljava/lang/String;

.field public final synthetic i:Ljava/util/Map;

.field public final synthetic j:J

.field public final synthetic k:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/log/a;->e:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/common/log/a;->h:Ljava/lang/String;

    iput-object p6, p0, Lcom/honeyspace/common/log/a;->i:Ljava/util/Map;

    iput-wide p3, p0, Lcom/honeyspace/common/log/a;->j:J

    iput-object p5, p0, Lcom/honeyspace/common/log/a;->k:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/common/log/a;->e:Ljava/lang/String;

    iget-object v1, p0, Lcom/honeyspace/common/log/a;->h:Ljava/lang/String;

    iget-object v5, p0, Lcom/honeyspace/common/log/a;->i:Ljava/util/Map;

    iget-wide v2, p0, Lcom/honeyspace/common/log/a;->j:J

    iget-object v4, p0, Lcom/honeyspace/common/log/a;->k:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/common/log/SALoggingUtils;->a(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    return-void
.end method
