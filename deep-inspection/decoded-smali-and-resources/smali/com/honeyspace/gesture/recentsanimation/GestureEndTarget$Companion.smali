.class public final Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

.field private static final HOME:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

.field private static final LAST_TASK:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

.field private static final NEW_TASK:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

.field private static final RECENTS:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->$$INSTANCE:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$HOME$1;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$HOME$1;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->HOME:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$RECENTS$1;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->RECENTS:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$NEW_TASK$1;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$NEW_TASK$1;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->NEW_TASK:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$LAST_TASK$1;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion$LAST_TASK$1;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->LAST_TASK:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getHOME()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;
    .locals 0

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->HOME:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    return-object p0
.end method

.method public final getLAST_TASK()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;
    .locals 0

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->LAST_TASK:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    return-object p0
.end method

.method public final getNEW_TASK()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;
    .locals 0

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->NEW_TASK:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    return-object p0
.end method

.method public final getRECENTS()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;
    .locals 0

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->RECENTS:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    return-object p0
.end method
