.class Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;
.super Ljava/lang/Object;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Snapshot"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field final className:Ljava/lang/String;

.field final desc:Ljava/lang/String;

.field final sensitive:Z

.field final text:Ljava/lang/String;

.field final viewId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Z)V
    .locals 0

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->text:Ljava/lang/String;

    .line 130
    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->desc:Ljava/lang/String;

    .line 131
    iput-object p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->viewId:Ljava/lang/String;

    .line 132
    iput-object p4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->className:Ljava/lang/String;

    .line 133
    iput-object p5, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->bounds:Landroid/graphics/Rect;

    .line 134
    iput-boolean p6, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->sensitive:Z

    .line 135
    return-void
.end method
