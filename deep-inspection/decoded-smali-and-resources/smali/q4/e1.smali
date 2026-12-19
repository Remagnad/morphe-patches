.class public final Lq4/e1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public c:Lcom/honeyspace/common/stub/SamsungAccountManager;

.field public d:Lcom/honeyspace/common/stub/ExtukManager;

.field public e:Lq4/d1;

.field public f:Lq4/d1;

.field public g:Lum/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/e1;->a:Landroid/content/Context;

    const-string p1, "UpdateCheckTask"

    iput-object p1, p0, Lq4/e1;->b:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-direct {p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;-><init>()V

    iput-object p1, p0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    new-instance p1, Lcom/honeyspace/common/stub/ExtukManager;

    invoke-direct {p1}, Lcom/honeyspace/common/stub/ExtukManager;-><init>()V

    iput-object p1, p0, Lq4/e1;->d:Lcom/honeyspace/common/stub/ExtukManager;

    return-void
.end method
