"
A State models a situation during which some (usually implicit) invariant condition holds.
"
Class {
	#name : 'OPUMLState',
	#superclass : 'OPUMLElement',
	#instVars : [
		'connections',
		'connectionPoints',
		'deferrableTriggers',
		'doActivity',
		'entry',
		'exit',
		'redefinedState',
		'regions',
		'stateInvariant',
		'submachine'
	],
	#category : 'OpenPonk-UML-Metamodel-StateMachines',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'StateMachines'
}

{ #category : 'private - Vertex' }
OPUMLState >> basicIncomings [
	^ (sharedGeneralizations at: #Vertex) basicIncomings
]

{ #category : 'private - Vertex' }
OPUMLState >> basicOutgoings [
	^ (sharedGeneralizations at: #Vertex) basicOutgoings
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLState >> connectionPoints [
	"The entry and exit Pseudostates of a composite State. These can only be entry or exit Pseudostates, and they must have different names. They can only be defined for composite States."
	^ connectionPoints ifNil: [ connectionPoints := (OPUMLToManyLinks on: self identity opposite: #state:) slotSelector: #connectionPoints; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLState >> connectionPoints: aPseudostate [
	"The entry and exit Pseudostates of a composite State. These can only be entry or exit Pseudostates, and they must have different names. They can only be defined for composite States."
	self connectionPoints replaceAllWith: aPseudostate
]

{ #category : 'accessing' }
OPUMLState >> connections [
	"The entry and exit connection points used in conjunction with this (submachine) State, i.e., as targets and sources, respectively, in the Region with the submachine State. A connection point reference references the corresponding definition of a connection point Pseudostate in the StateMachine referenced by the submachine State."
	^ connections ifNil: [ connections := (OPUMLToManyLinks on: self identity opposite: #state:) slotSelector: #connections; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLState >> connections: aConnectionPointReference [
	"The entry and exit connection points used in conjunction with this (submachine) State, i.e., as targets and sources, respectively, in the Region with the submachine State. A connection point reference references the corresponding definition of a connection point Pseudostate in the StateMachine referenced by the submachine State."
	self connections replaceAllWith: aConnectionPointReference
]

{ #category : 'accessing - Vertex' }
OPUMLState >> container [
	^ (sharedGeneralizations at: #Vertex) container
]

{ #category : 'accessing - Vertex' }
OPUMLState >> container: aRegion [
	(sharedGeneralizations at: #Vertex) container: aRegion
]

{ #category : 'operations - stubs' }
OPUMLState >> containingStateMachineStub [
	"The query containingStateMachine() returns the StateMachine that contains the State either directly or transitively."
	
	"{OCL} result = (container.containingStateMachine())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLState >> deferrableTriggers [
	"A list of Triggers that are candidates to be retained by the StateMachine if they trigger no Transitions out of the State (not consumed). A deferred Trigger is retained until the StateMachine reaches a State configuration where it is no longer deferred."
	^ deferrableTriggers ifNil: [ deferrableTriggers := (OPUMLToManyLinks on: self identity) slotSelector: #deferrableTriggers; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLState >> deferrableTriggers: aTrigger [
	"A list of Triggers that are candidates to be retained by the StateMachine if they trigger no Transitions out of the State (not consumed). A deferred Trigger is retained until the StateMachine reaches a State configuration where it is no longer deferred."
	self deferrableTriggers replaceAllWith: aTrigger
]

{ #category : 'accessing' }
OPUMLState >> doActivity [
	"An optional Behavior that is executed while being in the State. The execution starts when this State is entered, and ceases either by itself when done, or when the State is exited, whichever comes first."
	^ doActivity
]

{ #category : 'accessing' }
OPUMLState >> doActivity: aBehavior [
	"An optional Behavior that is executed while being in the State. The execution starts when this State is entered, and ceases either by itself when done, or when the State is exited, whichever comes first."
	| anOldDoActivity |
	anOldDoActivity := doActivity.
	doActivity := aBehavior.
	(OPUMLToOneLink on: self identity slot: #doActivity:)
		beComposite;
		updateFrom: anOldDoActivity to: doActivity
]

{ #category : 'accessing - Namespace' }
OPUMLState >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLState >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing' }
OPUMLState >> entry [
	"An optional Behavior that is executed whenever this State is entered regardless of the Transition taken to reach the State. If defined, entry Behaviors are always executed to completion prior to any internal Behavior or Transitions performed within the State."
	^ entry
]

{ #category : 'accessing' }
OPUMLState >> entry: aBehavior [
	"An optional Behavior that is executed whenever this State is entered regardless of the Transition taken to reach the State. If defined, entry Behaviors are always executed to completion prior to any internal Behavior or Transitions performed within the State."
	| anOldEntry |
	anOldEntry := entry.
	entry := aBehavior.
	(OPUMLToOneLink on: self identity slot: #entry:)
		beComposite;
		updateFrom: anOldEntry to: entry
]

{ #category : 'accessing' }
OPUMLState >> exit [
	"An optional Behavior that is executed whenever this State is exited regardless of which Transition was taken out of the State. If defined, exit Behaviors are always executed to completion only after all internal and transition Behaviors have completed execution."
	^ exit
]

{ #category : 'accessing' }
OPUMLState >> exit: aBehavior [
	"An optional Behavior that is executed whenever this State is exited regardless of which Transition was taken out of the State. If defined, exit Behaviors are always executed to completion only after all internal and transition Behaviors have completed execution."
	| anOldExit |
	anOldExit := exit.
	exit := aBehavior.
	(OPUMLToOneLink on: self identity slot: #exit:)
		beComposite;
		updateFrom: anOldExit to: exit
]

{ #category : 'accessing - Namespace' }
OPUMLState >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - Vertex' }
OPUMLState >> incomings [
	^ (sharedGeneralizations at: #Vertex) incomings
]

{ #category : 'initialization' }
OPUMLState >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #RedefinableElement.
		sharedGeneralizations at: #Namespace.
		sharedGeneralizations at: #Vertex.
	}
]

{ #category : 'initialization' }
OPUMLState >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Vertex put: (OPUMLVertex newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #State put: self.
]

{ #category : 'accessing' }
OPUMLState >> isComposite [
	"A state with isComposite=true is said to be a composite State. A composite State is a State that contains at least one Region."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLState >> isCompositeStub [
	"A composite State is a State with at least one Region."
	
	"{OCL} result = (region->notEmpty())"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLState >> isConsistentWithStub [
	"The query isConsistentWith() specifies that a redefining State is consistent with a redefined State provided that the redefining State is an extension of the redefined State A simple State can be redefined (extended) to become a composite State (by adding one or more Regions) and a composite State can be redefined (extended) by adding Regions and by adding Vertices, States, and Transitions to inherited Regions. All States may add or replace entry, exit, and 'doActivity' Behaviors."
	
	"pre: {OCL} redefiningElement.isRedefinitionContextValid(self)"
	"{OCL} result = (-- the following is merely a default body; it is expected that the specific form of this constraint will be specified by profiles
true)"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLState >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLState >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing' }
OPUMLState >> isOrthogonal [
	"A State with isOrthogonal=true is said to be an orthogonal composite State An orthogonal composite State contains two or more Regions."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLState >> isOrthogonalStub [
	"An orthogonal State is a composite state with at least 2 regions."
	
	"{OCL} result = (region->size () > 1)"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLState >> isRedefinitionContextValidStub [
	"The query isRedefinitionContextValid() specifies whether the redefinition contexts of a State are properly related to the redefinition contexts of the specified State to allow this element to redefine the other. This means that the containing Region of a redefining State must redefine the containing Region of the redefined State."
	
	"{OCL} result = (if redefinedElement.oclIsKindOf(State) then
  let redefinedState : State = redefinedElement.oclAsType(State) in
    container.redefinedElement.oclAsType(Region)->exists(r:Region |
      r.subvertex->includes(redefinedState))
else
  false
endif)"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLState >> isSimple [
	"A State with isSimple=true is said to be a simple State A simple State does not have any Regions and it does not refer to any submachine StateMachine."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLState >> isSimpleStub [
	"A simple State is a State without any regions."
	
	"{OCL} result = ((region->isEmpty()) and not isSubmachineState())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLState >> isSubmachineState [
	"A State with isSubmachineState=true is said to be a submachine State Such a State refers to another StateMachine(submachine)."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLState >> isSubmachineStateStub [
	"Only submachine State references another StateMachine."
	
	"{OCL} result = (submachine <> null)"
	
	self notYetImplemented

]

{ #category : 'accessing - Namespace' }
OPUMLState >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self connectionPoints do: [ :each | collectedElements addIfNotPresent: each ].
	self connections do: [ :each | collectedElements addIfNotPresent: each ].
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self regions do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - Vertex' }
OPUMLState >> outgoings [
	^ (sharedGeneralizations at: #Vertex) outgoings
]

{ #category : 'accessing' }
OPUMLState >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self connectionPoints do: [ :each | collectedElements addIfNotPresent: each ].
	self connections do: [ :each | collectedElements addIfNotPresent: each ].
	self deferrableTriggers do: [ :each | collectedElements addIfNotPresent: each ].
	self doActivity ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self entry ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self exit ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self regions do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLState >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self connectionPoints do: [ :each | collectedElements addIfNotPresent: each ].
	self connections do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self regions do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLState >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLState >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLState >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLState >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLState >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedState ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLState >> redefinedState [
	"The State of which this State is a redefinition."
	^ redefinedState
]

{ #category : 'accessing' }
OPUMLState >> redefinedState: aState [
	"The State of which this State is a redefinition."
	redefinedState := aState
]

{ #category : 'accessing' }
OPUMLState >> redefinitionContext [
	"References the Classifier in which context this element may be redefined."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLState >> redefinitionContextStub [
	"The redefinition context of a State is the nearest containing StateMachine."
	
	"{OCL} result = (let sm : StateMachine = containingStateMachine() in
if sm._'context' = null or sm.general->notEmpty() then
  sm
else
  sm._'context'
endif)"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLState >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ self redefinitionContext ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLState >> regions [
	"The Regions owned directly by the State."
	^ regions ifNil: [ regions := (OPUMLToManyLinks on: self identity opposite: #state:) slotSelector: #regions; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLState >> regions: aRegion [
	"The Regions owned directly by the State."
	self regions replaceAllWith: aRegion
]

{ #category : 'accessing' }
OPUMLState >> stateInvariant [
	"Specifies conditions that are always true when this State is the current State. In ProtocolStateMachines state invariants are additional conditions to the preconditions of the outgoing Transitions, and to the postcondition of the incoming Transitions."
	^ stateInvariant
]

{ #category : 'accessing' }
OPUMLState >> stateInvariant: aConstraint [
	"Specifies conditions that are always true when this State is the current State. In ProtocolStateMachines state invariants are additional conditions to the preconditions of the outgoing Transitions, and to the postcondition of the incoming Transitions."
	| anOldStateInvariant |
	anOldStateInvariant := stateInvariant.
	stateInvariant := aConstraint.
	(OPUMLToOneLink on: self identity slot: #stateInvariant:)
		beComposite;
		beNamespaceMember;
		supersetSelectors: #( #ownedRules );
		updateFrom: anOldStateInvariant to: stateInvariant
]

{ #category : 'accessing' }
OPUMLState >> submachine [
	"The StateMachine that is to be inserted in place of the (submachine) State."
	^ submachine
]

{ #category : 'accessing' }
OPUMLState >> submachine: aStateMachine [
	"The StateMachine that is to be inserted in place of the (submachine) State."
	| anOldSubmachine |
	anOldSubmachine := submachine.
	submachine := aStateMachine.
	(OPUMLToOneLink on: self identity slot: #submachine:)
		oppositeToMany: #submachineStates;
		updateFrom: anOldSubmachine to: submachine
]

{ #category : 'subsetting' }
OPUMLState >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #ownedRules ifTrue: [ ^ #( #stateInvariant: ) ].
	^ #(  )
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLState >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
