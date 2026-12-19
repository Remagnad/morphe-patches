.class public final Lk4/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk4/h0;


# static fields
.field public static final e:Lk4/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lk4/n;

    invoke-direct {v0}, Lk4/n;-><init>()V

    sput-object v0, Lk4/n;->e:Lk4/n;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Ll4/b;F)Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, Lk4/o;->d(Ll4/b;)F

    move-result p0

    mul-float/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
