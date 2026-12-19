.class public final Lxb/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public i:Landroidx/appcompat/widget/f2;

.field public j:Landroid/view/MotionEvent;

.field public k:Lum/c;

.field public final l:Ln0/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxb/a;->e:Landroid/content/Context;

    const-string p1, "ContextPopupMenu"

    iput-object p1, p0, Lxb/a;->h:Ljava/lang/String;

    new-instance p1, Ln0/f;

    const/4 v0, 0x7

    invoke-direct {p1, v0, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lxb/a;->l:Ln0/f;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lxb/a;->h:Ljava/lang/String;

    return-object p0
.end method
