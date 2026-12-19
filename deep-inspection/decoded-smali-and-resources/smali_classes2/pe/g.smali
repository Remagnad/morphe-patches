.class public abstract Lpe/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/android/systemui/shared/recents/model/Task;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/shared/recents/model/Task;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpe/g;->e:Landroid/content/Context;

    iput-object p2, p0, Lpe/g;->h:Lcom/android/systemui/shared/recents/model/Task;

    return-void
.end method


# virtual methods
.method public final a()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lpe/g;->e:Landroid/content/Context;

    return-object p0
.end method

.method public final b()Lcom/android/systemui/shared/recents/model/Task;
    .locals 0

    iget-object p0, p0, Lpe/g;->h:Lcom/android/systemui/shared/recents/model/Task;

    return-object p0
.end method

.method public abstract c()Ljava/lang/String;
.end method

.method public d()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public e()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public f()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public abstract g()V
.end method
