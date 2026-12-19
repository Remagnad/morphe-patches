.class public final Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Result;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# static fields
.field public static final CONTEXT_FENCE_ALREADY_USED_KEY:I = 0x8

.field public static final CONTEXT_FENCE_CONTAINS_UNSUPPORTED_CONDITIONS:I = 0x9

.field public static final CONTEXT_FENCE_INVALID_ARGUMENT:I = 0x3

.field public static final CONTEXT_FENCE_IS_NOT_WORKING:I = -0x1

.field public static final CONTEXT_FENCE_NON_EXISTENT_KEY:I = 0x4

.field public static final CONTEXT_FENCE_OPERATION_COMPLETED:I = 0x1

.field public static final CONTEXT_FENCE_OPERATION_FAILED:I = 0x2

.field public static final CONTEXT_FENCE_TOO_FEW_CONDITIONS:I = 0x5

.field public static final CONTEXT_FENCE_TOO_MANY_CONDITIONS:I = 0x6

.field public static final CONTEXT_FENCE_TOO_MANY_CONTEXT_FENCES:I = 0x7

.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Result;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Result;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Result;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Result;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Result;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
