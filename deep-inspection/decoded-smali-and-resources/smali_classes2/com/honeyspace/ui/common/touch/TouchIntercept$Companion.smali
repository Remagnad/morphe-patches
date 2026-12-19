.class public final Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/touch/TouchIntercept;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;

.field public static final HORIZONTAL:I = 0x1

.field public static final VERTICAL:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
