.class public final Lp7/c;
.super Lp7/b;
.source "SourceFile"


# static fields
.field public static final b:Lp7/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lp7/c;

    invoke-direct {v0}, Lp7/c;-><init>()V

    sput-object v0, Lp7/c;->b:Lp7/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lp7/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final l(ILjava/lang/CharSequence;)I
    .locals 0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p0

    invoke-static {p1, p0}, Lxn/s;->i(II)V

    const/4 p0, -0x1

    return p0
.end method

.method public final n(C)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
