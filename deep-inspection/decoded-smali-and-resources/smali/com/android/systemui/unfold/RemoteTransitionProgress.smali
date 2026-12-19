.class public final Lcom/android/systemui/unfold/RemoteTransitionProgress;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

.field private final remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;


# direct methods
.method public constructor <init>(Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;)V
    .locals 1

    const-string v0, "localProvider"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "remoteReceiver"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    iput-object p2, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    return-void
.end method

.method public static synthetic copy$default(Lcom/android/systemui/unfold/RemoteTransitionProgress;Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;ILjava/lang/Object;)Lcom/android/systemui/unfold/RemoteTransitionProgress;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/unfold/RemoteTransitionProgress;->copy(Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;)Lcom/android/systemui/unfold/RemoteTransitionProgress;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    return-object p0
.end method

.method public final component2()Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    return-object p0
.end method

.method public final copy(Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;)Lcom/android/systemui/unfold/RemoteTransitionProgress;
    .locals 0

    const-string p0, "localProvider"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "remoteReceiver"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/unfold/RemoteTransitionProgress;-><init>(Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/android/systemui/unfold/RemoteTransitionProgress;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/android/systemui/unfold/RemoteTransitionProgress;

    iget-object v1, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    iget-object v3, p1, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    iget-object p1, p1, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getLocalProvider()Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    return-object p0
.end method

.method public final getRemoteReceiver()Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteTransitionProgress(localProvider="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->localProvider:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", remoteReceiver="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/systemui/unfold/RemoteTransitionProgress;->remoteReceiver:Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider$TransitionProgressListener;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
