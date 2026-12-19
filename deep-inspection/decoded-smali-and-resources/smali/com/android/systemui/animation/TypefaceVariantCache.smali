.class public interface abstract Lcom/android/systemui/animation/TypefaceVariantCache;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/animation/TypefaceVariantCache$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/systemui/animation/TypefaceVariantCache$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/android/systemui/animation/TypefaceVariantCache$Companion;->$$INSTANCE:Lcom/android/systemui/animation/TypefaceVariantCache$Companion;

    sput-object v0, Lcom/android/systemui/animation/TypefaceVariantCache;->Companion:Lcom/android/systemui/animation/TypefaceVariantCache$Companion;

    return-void
.end method


# virtual methods
.method public abstract getTypefaceForVariant(Ljava/lang/String;)Landroid/graphics/Typeface;
.end method
