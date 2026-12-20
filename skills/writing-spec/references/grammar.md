# Grammar

When users act on things, the spec states the model before the flows: what
the product is made of, before how it looks. Default to one feature area and
state the scope. For a change to an existing product, extract the model that
area ships first (`frontend-grammar` audits it), then design the change.

## Nouns

A noun is something users find, refer to and act on. It has instances and a
lifecycle. Views and collections (dashboard, feed, inbox) show nouns rather
than being nouns, unless users create, name or share them, like folders or
saved views. An attribute that never needs its own verbs is not a noun.

List each noun with its few core attributes, in the words users use.
Include existing nouns the new ones depend on, marked as existing. Resist
new nouns: each one costs learning and interacts with all the others.
Prefer a concept users already know.

## Relationships

For each pair that relates: containment and cardinality. State inheritance
explicitly (permissions, settings, visibility); that's where surprises live.

## Matrix

A table with nouns as rows and verbs as columns, a mark where the verb
applies. Where permissions differ by role, add a second table of roles ×
nouns with the verbs each role has.

Read the shape, not just the cells:
- Verbs on sibling nouns that do the same thing in the data are one verb;
  merge them so each verb spans more nouns.
- A blank cell on a sibling noun is a question: either the verb applies, or
  there's a stated reason it doesn't.
- A verb that introduces a noun not on the list sends you back to Nouns.

## Generic verbs

Copy, move, delete, undo and share should mean the same thing on every noun.
For each, record the effect on children and references: does duplicating
copy the grants, does moving to another space change who can see it, does
deleting take comments with it, what does undo restore?

## Concepts

Some behaviour is not a noun: Trash, Draft, Invitation, Upvote, Follow. A
concept may share a noun's name; it describes the behaviour, not the
object. List one only when a verb's effect reaches past its own noun or
across time:

- Purpose: the need it serves, specific enough to test.
- Principle: "if you do X, then Y", the one scenario that shows it working.

One concept, one purpose. When a concept serves two (a star that both
bookmarks and publicly upvotes), name both and say which wins.

## Places

Every noun has one home where its verbs live and which links to its related
nouns: its own URL, or for a dependent noun, a row in its parent's home.
Relationships are the navigation; a global menu alone is not.

If something blocks the page and holds more than one decision (browsing, a
multi-step form, content worth linking), it's a place: give it a route and
make browser back work. A modal is for one short decision about something
already on screen.

## Lexicon

One name per noun, verb and attribute, plus the synonyms to avoid. Keep the
product's existing names unless they are the defect.

## Format

The model as tables, in this order:

```
Nouns       | Attributes
Document    | title, owner, space, general access
Grant       | person or group, role
Invitation  | email, role, sent at
Space       | (existing)

Relations   Space ⊃ Document (Document inherits Space grants); Document 1–* Grant

Verbs       | share | change role | revoke | resend | copy link
Document    |   ✓   |             |        |        |    ✓
Grant       |       |      ✓      |   ✓    |        |
Invitation  |       |      ✓      |   ✓    |   ✓    |
            Merged: Invitation "cancel" into revoke

Generic     Duplicate Document: grants not copied. Move: inherited grants change
Concepts    Invitation. Purpose: give access to someone without an account.
            Principle: invite an email; they sign up and have the role.
Places      Document page; Access list on it (Grants and Invitations as rows);
            share panel, non-blocking
Lexicon     access, share, role (Viewer < Commenter < Editor);
            avoid permission, collaborator
```

The model stops before layout: no components or styling. The flows that
follow use only its nouns and names. Decisions the model can't make on its
own go to Open Decisions.
