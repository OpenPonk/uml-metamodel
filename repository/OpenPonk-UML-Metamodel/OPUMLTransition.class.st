"
A Transition represents an arc between exactly one source Vertex and exactly one Target vertex (the source and targets may be the same Vertex). It may form part of a compound transition, which takes the StateMachine from one steady State configuration to another, representing the full response of the StateMachine to an occurrence of an Event that triggered it.
"
Class {
	#name : 'OPUMLTransition',
	#superclass : 'OPUMLElement',
	#instVars : [
		'container',
		'effect',
		'guard',
		'kind',
		'redefinedTransition',
		'source',
		'target',
		'triggers'
	],
	#category : 'OpenPonk-UML-Metamodel-StateMachines',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'StateMachines'
}

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLTransition >> container [
	"Designates the Region that owns this Transition."
	^ container
]

{ #category : 'accessing' }
OPUMLTransition >> container: aRegion [
	"Designates the Region that owns this Transition."
	| anOldContainer |
	anOldContainer := container.
	container := aRegion.
	(OPUMLToOneLink on: self identity slot: #container:)
		oppositeToMany: #transitions;
		updateFrom: anOldContainer to: container
]

{ #category : 'operations - stubs' }
OPUMLTransition >> containingStateMachineStub [
	"The query containingStateMachine() returns the StateMachine that contains the Transition either directly or transitively."
	
	"{OCL} result = (container.containingStateMachine())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLTransition >> effect [
	"Specifies an optional behavior to be performed when the Transition fires."
	^ effect
]

{ #category : 'accessing' }
OPUMLTransition >> effect: aBehavior [
	"Specifies an optional behavior to be performed when the Transition fires."
	| anOldEffect |
	anOldEffect := effect.
	effect := aBehavior.
	(OPUMLToOneLink on: self identity slot: #effect:)
		beComposite;
		updateFrom: anOldEffect to: effect
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing' }
OPUMLTransition >> guard [
	"A guard is a Constraint that provides a fine-grained control over the firing of the Transition. The guard is evaluated when an Event occurrence is dispatched by the StateMachine. If the guard is true at that time, the Transition may be enabled, otherwise, it is disabled. Guards should be pure expressions without side effects. Guard expressions with side effects are ill formed."
	^ guard
]

{ #category : 'accessing' }
OPUMLTransition >> guard: aConstraint [
	"A guard is a Constraint that provides a fine-grained control over the firing of the Transition. The guard is evaluated when an Event occurrence is dispatched by the StateMachine. If the guard is true at that time, the Transition may be enabled, otherwise, it is disabled. Guards should be pure expressions without side effects. Guard expressions with side effects are ill formed."
	| anOldGuard |
	anOldGuard := guard.
	guard := aConstraint.
	(OPUMLToOneLink on: self identity slot: #guard:)
		beComposite;
		beNamespaceMember;
		supersetSelectors: #( #ownedRules );
		updateFrom: anOldGuard to: guard
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'initialization' }
OPUMLTransition >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Namespace.
		sharedGeneralizations at: #RedefinableElement.
	}
]

{ #category : 'initialization' }
OPUMLTransition >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Transition put: self.
]

{ #category : 'operations - stubs' }
OPUMLTransition >> isConsistentWithStub [
	"The query isConsistentWith() specifies that a redefining Transition is consistent with a redefined Transition provided that the redefining Transition has the following relation to the redefined Transition: A redefining Transition redefines all properties of the corresponding redefined Transition except the source State and the Trigger."
	
	"pre: {OCL} redefiningElement.isRedefinitionContextValid(self)"
	"{OCL} result = (-- the following is merely a default body; it is expected that the specific form of this constraint will be specified by profiles
true)"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLTransition >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLTransition >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing' }
OPUMLTransition >> kind [
	"Indicates the precise type of the Transition."
	^ kind ifNil: [ kind := OPUMLTransitionKind new external ]
]

{ #category : 'accessing' }
OPUMLTransition >> kind: aTransitionKind [
	"Indicates the precise type of the Transition."
	kind := aTransitionKind
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLTransition >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self effect ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self triggers do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	^ self ownedRules asArray
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLTransition >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLTransition >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedTransition ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLTransition >> redefinedTransition [
	"The Transition that is redefined by this Transition."
	^ redefinedTransition
]

{ #category : 'accessing' }
OPUMLTransition >> redefinedTransition: aTransition [
	"The Transition that is redefined by this Transition."
	redefinedTransition := aTransition
]

{ #category : 'accessing' }
OPUMLTransition >> redefinitionContext [
	"References the Classifier in which context this element may be redefined."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLTransition >> redefinitionContextStub [
	"The redefinition context of a Transition is the nearest containing StateMachine."
	
	"{OCL} result = (let sm : StateMachine = containingStateMachine() in
if sm._'context' = null or sm.general->notEmpty() then
  sm
else
  sm._'context'
endif)"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLTransition >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ self redefinitionContext ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLTransition >> source [
	"Designates the originating Vertex (State or Pseudostate) of the Transition."
	^ source
]

{ #category : 'accessing' }
OPUMLTransition >> source: aVertex [
	"Designates the originating Vertex (State or Pseudostate) of the Transition."
	| anOldSource |
	anOldSource := source.
	source := aVertex.
	(OPUMLToOneLink on: self identity slot: #source:)
		oppositeToMany: #basicOutgoings;
		updateFrom: anOldSource to: source
]

{ #category : 'subsetting' }
OPUMLTransition >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #ownedRules ifTrue: [ ^ #( #guard: ) ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLTransition >> target [
	"Designates the target Vertex that is reached when the Transition is taken."
	^ target
]

{ #category : 'accessing' }
OPUMLTransition >> target: aVertex [
	"Designates the target Vertex that is reached when the Transition is taken."
	| anOldTarget |
	anOldTarget := target.
	target := aVertex.
	(OPUMLToOneLink on: self identity slot: #target:)
		oppositeToMany: #basicIncomings;
		updateFrom: anOldTarget to: target
]

{ #category : 'accessing' }
OPUMLTransition >> triggers [
	"Specifies the Triggers that may fire the transition."
	^ triggers ifNil: [ triggers := (OPUMLToManyLinks on: self identity) slotSelector: #triggers; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLTransition >> triggers: aTrigger [
	"Specifies the Triggers that may fire the transition."
	self triggers replaceAllWith: aTrigger
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLTransition >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
