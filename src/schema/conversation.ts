import { z } from "zod";

// Author metadata (user, assistant, system, tool)
export const AuthorSchema = z.object({
  role: z.enum(["user", "assistant", "system", "tool"]),
  name: z.string().nullable().optional(),
  metadata: z.record(z.unknown()).optional(),
});

// Message content (text only for now)
export const MessageContentSchema = z.object({
  content_type: z.string(), // e.g. "text"
  parts: z.array(z.string()),
});

// Metadata for assistant messages (trace, model, etc.)
export const MessageMetadataSchema = z.object({
  request_id: z.string().optional(),
  model_slug: z.string().optional(),
  default_model_slug: z.string().optional(),
  parent_id: z.string().optional(),
  timestamp_: z.string().optional(),
  is_complete: z.boolean().optional(),
  is_visually_hidden_from_conversation: z.boolean().optional(),
  finish_details: z
    .object({
      type: z.string().optional(),
      stop_tokens: z.array(z.number()).optional(),
    })
    .optional(),
  citations: z.array(z.unknown()).optional(),
  content_references: z.array(z.unknown()).optional(),
}).passthrough();

// Individual message node in the conversation graph
export const MessageSchema = z.object({
  id: z.string(),
  author: AuthorSchema,
  create_time: z.number().nullable().optional(),
  update_time: z.number().nullable().optional(),
  status: z.string().optional(),
  end_turn: z.boolean().nullable().optional(),
  weight: z.number().optional(),
  recipient: z.string().nullable().optional(),
  channel: z.string().nullable().optional(),
  content: MessageContentSchema,
  metadata: MessageMetadataSchema.optional(),
});

// Node in the conversation DAG
export const MessageNodeSchema = z.object({
  id: z.string(),
  parent: z.string().nullable(),
  children: z.array(z.string()),
  message: MessageSchema.nullable(),
});

// The top-level conversation object
export const ConversationSchema = z.object({
  id: z.string(),
  conversation_id: z.string(),
  title: z.string(),
  create_time: z.number(),
  update_time: z.number(),
  current_node: z.string(),
  mapping: z.record(MessageNodeSchema),

  default_model_slug: z.string().optional(),
  gizmo_id: z.string().nullable().optional(),
  gizmo_type: z.string().nullable().optional(),
  plugin_ids: z.array(z.string()).nullable().optional(),
  voice: z.string().nullable().optional(),
  async_status: z.string().nullable().optional(),

  blocked_urls: z.array(z.string()),
  safe_urls: z.array(z.string()),

  disabled_tool_ids: z.array(z.string()).optional(),
  memory_scope: z.string().optional(),

  is_archived: z.boolean(),
  is_starred: z.boolean().nullable(),
  is_do_not_remember: z.boolean(),

  conversation_origin: z.string().nullable().optional(),
  conversation_template_id: z.string().nullable().optional(),
  moderation_results: z.array(z.unknown()).optional(),
});

// The full exported file
export const ConversationsJsonSchema = z.array(ConversationSchema);
