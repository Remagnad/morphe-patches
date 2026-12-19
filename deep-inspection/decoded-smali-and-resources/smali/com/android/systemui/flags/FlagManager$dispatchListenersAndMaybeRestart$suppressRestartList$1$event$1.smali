.class public final Lcom/android/systemui/flags/FlagManager$dispatchListenersAndMaybeRestart$suppressRestartList$1$event$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/flags/FlagListenable$FlagEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/flags/FlagManager;->dispatchListenersAndMaybeRestart(Ljava/lang/String;Ljava/util/function/Consumer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $didRequestNoRestart:Lkotlin/jvm/internal/v;

.field private final flagName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lkotlin/jvm/internal/v;)V
    .locals 0

    iput-object p2, p0, Lcom/android/systemui/flags/FlagManager$dispatchListenersAndMaybeRestart$suppressRestartList$1$event$1;->$didRequestNoRestart:Lkotlin/jvm/internal/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/flags/FlagManager$dispatchListenersAndMaybeRestart$suppressRestartList$1$event$1;->flagName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFlagName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/flags/FlagManager$dispatchListenersAndMaybeRestart$suppressRestartList$1$event$1;->flagName:Ljava/lang/String;

    return-object p0
.end method

.method public requestNoRestart()V
    .locals 1

    iget-object p0, p0, Lcom/android/systemui/flags/FlagManager$dispatchListenersAndMaybeRestart$suppressRestartList$1$event$1;->$didRequestNoRestart:Lkotlin/jvm/internal/v;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lkotlin/jvm/internal/v;->e:Z

    return-void
.end method
