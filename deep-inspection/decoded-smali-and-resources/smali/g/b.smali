.class public abstract Lg/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/parser/a;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lg/a;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Ld0/h;Ld0/d;)Z
.end method

.method public abstract b(Ld0/h;Ljava/lang/Object;Ljava/lang/Object;)Z
.end method

.method public abstract c(Ld0/h;Ld0/g;Ld0/g;)Z
.end method

.method public abstract d(Ljava/lang/Class;Ljava/lang/reflect/Field;)Ljava/lang/reflect/Method;
.end method

.method public abstract e(Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
.end method

.method public abstract f()Landroid/net/Uri;
.end method

.method public abstract g(FFLw6/u;)V
.end method

.method public abstract h()I
.end method

.method public abstract i(Ljava/lang/Class;)[Ljava/lang/String;
.end method

.method public abstract j()Ljava/lang/String;
.end method

.method public abstract k()Ljava/lang/String;
.end method

.method public l(ILjava/lang/CharSequence;)I
    .locals 2

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p1, v0}, Lxn/s;->i(II)V

    :goto_0
    if-ge p1, v0, :cond_1

    invoke-interface {p2, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Lg/b;->n(C)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_1
    return p1
.end method

.method public abstract m(Ljava/lang/Class;)Z
.end method

.method public abstract n(C)Z
.end method

.method public abstract o(Ld0/g;Ld0/g;)V
.end method

.method public abstract p(Ld0/g;Ljava/lang/Thread;)V
.end method
