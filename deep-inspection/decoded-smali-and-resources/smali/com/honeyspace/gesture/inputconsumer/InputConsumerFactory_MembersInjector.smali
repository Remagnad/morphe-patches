.class public final Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;",
        ">;"
    }
.end annotation


# instance fields
.field private final vibratorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;->vibratorProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectVibrator(Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;->vibratorProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/utils/Vibrator;

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;->injectVibrator(Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;Lcom/honeyspace/gesture/utils/Vibrator;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;->injectMembers(Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;)V

    return-void
.end method
