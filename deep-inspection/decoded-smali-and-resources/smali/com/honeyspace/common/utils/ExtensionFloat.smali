.class public final Lcom/honeyspace/common/utils/ExtensionFloat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/ExtensionFloat;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final comp(F)F
    .locals 0

    const/4 p0, 0x1

    int-to-float p0, p0

    sub-float/2addr p0, p1

    return p0
.end method
