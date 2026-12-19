.class public final Lcom/android/systemui/log/LogBufferKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final FROZEN_MESSAGE:Lcom/android/systemui/log/LogMessageImpl;

.field private static final TAG:Ljava/lang/String; = "LogBuffer"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/android/systemui/log/LogMessageImpl;->Factory:Lcom/android/systemui/log/LogMessageImpl$Factory;

    invoke-virtual {v0}, Lcom/android/systemui/log/LogMessageImpl$Factory;->create()Lcom/android/systemui/log/LogMessageImpl;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/log/LogBufferKt;->FROZEN_MESSAGE:Lcom/android/systemui/log/LogMessageImpl;

    return-void
.end method

.method public static final synthetic access$getFROZEN_MESSAGE$p()Lcom/android/systemui/log/LogMessageImpl;
    .locals 1

    sget-object v0, Lcom/android/systemui/log/LogBufferKt;->FROZEN_MESSAGE:Lcom/android/systemui/log/LogMessageImpl;

    return-object v0
.end method
