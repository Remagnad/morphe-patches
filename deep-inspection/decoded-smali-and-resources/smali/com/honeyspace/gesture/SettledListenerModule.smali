.class public abstract Lcom/honeyspace/gesture/SettledListenerModule;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Module;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract bindSettledListener(Lcom/honeyspace/gesture/SettledEventImpl;)Lcom/honeyspace/gesture/session/SettledListener;
    .annotation runtime Ldagger/Binds;
    .end annotation
.end method
