.class public final Ltf/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static k:J


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Lmm/j;

.field public final j:Ljava/util/Hashtable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltf/d;->e:Landroid/content/Context;

    const-string p1, "EventInserter"

    iput-object p1, p0, Ltf/d;->h:Ljava/lang/String;

    new-instance p1, Lgf/a;

    const/16 v0, 0x9

    invoke-direct {p1, v0, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ltf/d;->i:Lmm/j;

    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Ltf/d;->j:Ljava/util/Hashtable;

    invoke-virtual {p1}, Ljava/util/Dictionary;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ltf/b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Open recent app"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v3, 0xb

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Open app options"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v3, 0x16

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Unlock app"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v3, 0x18

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Stop keeping open"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v3, 0x19

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Close all"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v3, 0x1a

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Close an app"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v3, 0x1b

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Select search"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v3, 0x1c

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v3, "Suggested apps"

    invoke-virtual {p1, v3, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/c;

    const/4 v3, 0x1

    invoke-direct {v1, p0, v3}, Ltf/c;-><init>(Ltf/d;I)V

    const-string v4, "Launch suggested app"

    invoke-virtual {p1, v4, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/c;

    invoke-direct {v1, p0, v2}, Ltf/c;-><init>(Ltf/d;I)V

    const-string v2, "More Settings"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    invoke-direct {v1, p0, v3}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "More Contact us"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "Options App info"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "Options Lock app"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "Options Pin this app"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "More options"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/4 v2, 0x6

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "Open in split screen view"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/4 v2, 0x7

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "Open in popup view"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    const/16 v2, 0x8

    invoke-direct {v1, p0, v2}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v2, "Open in full screen view"

    invoke-virtual {p1, v2, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ltf/b;

    invoke-direct {v1, p0, v0}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v0, "Keep open for quick launching"

    invoke-virtual {p1, v0, v1}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "# Keep opened"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0xc

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "# Locked"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0xd

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Long press and Make MW"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0xe

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Suggested apps setting"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Direct switch previous app"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Show handoff app"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0x11

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Launch handoff app"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0x12

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Open continuous app"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0x13

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Close handoff cue"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0x14

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Enter recents"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0x15

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string v1, "Next previous app by gesture swipe"

    invoke-virtual {p1, v1, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ltf/b;

    const/16 v1, 0x17

    invoke-direct {v0, p0, v1}, Ltf/b;-><init>(Ltf/d;I)V

    const-string p0, "Select FGS"

    invoke-virtual {p1, p0, v0}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static final a(Ltf/d;Ltf/a;)V
    .locals 3

    iget-object v0, p1, Ltf/a;->a:Ljava/lang/String;

    :try_start_0
    iget-object v1, p0, Ltf/d;->j:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Dictionary;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/function/Consumer;

    invoke-interface {v1, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is failed, e : "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final b()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Ltf/d;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ltf/d;->h:Ljava/lang/String;

    return-object p0
.end method
