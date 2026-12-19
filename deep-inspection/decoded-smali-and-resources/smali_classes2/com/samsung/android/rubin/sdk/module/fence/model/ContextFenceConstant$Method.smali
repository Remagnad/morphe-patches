.class public final Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Method;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Method"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Method;

.field public static final METHOD_ADD_CONTEXT_FENCE:Ljava/lang/String; = "add_context_fence"

.field public static final METHOD_GET_CONTEXT_FENCE_STATUS:Ljava/lang/String; = "get_context_fence_status"

.field public static final METHOD_GET_REGISTERED_CONTEXT_FENCES:Ljava/lang/String; = "get_registered_context_fences"

.field public static final METHOD_REMOVE_CONTEXT_FENCE:Ljava/lang/String; = "remove_context_fence"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Method;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Method;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Method;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Method;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
