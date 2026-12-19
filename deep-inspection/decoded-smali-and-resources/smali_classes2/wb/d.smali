.class public final Lwb/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/common/log/SALogging;

.field public c:Lum/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/log/SALogging;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwb/d;->a:Landroid/content/Context;

    iput-object p2, p0, Lwb/d;->b:Lcom/honeyspace/common/log/SALogging;

    return-void
.end method
