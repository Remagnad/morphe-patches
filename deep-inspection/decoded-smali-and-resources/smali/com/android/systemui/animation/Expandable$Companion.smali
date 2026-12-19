.class public final Lcom/android/systemui/animation/Expandable$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/animation/Expandable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/android/systemui/animation/Expandable$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/systemui/animation/Expandable$Companion;

    invoke-direct {v0}, Lcom/android/systemui/animation/Expandable$Companion;-><init>()V

    sput-object v0, Lcom/android/systemui/animation/Expandable$Companion;->$$INSTANCE:Lcom/android/systemui/animation/Expandable$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromView(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/android/systemui/animation/Expandable$Companion$fromView$1;

    invoke-direct {p0, p1}, Lcom/android/systemui/animation/Expandable$Companion$fromView$1;-><init>(Landroid/view/View;)V

    return-object p0
.end method
