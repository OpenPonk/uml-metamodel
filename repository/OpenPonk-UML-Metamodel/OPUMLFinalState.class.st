"
A special kind of State, which, when entered, signifies that the enclosing Region has completed. If the enclosing Region is directly contained in a StateMachine and all other Regions in that StateMachine also are completed, then it means that the entire StateMachine behavior is completed.
"
Class {
	#name : 'OPUMLFinalState',
	#superclass : 'OPUMLElement',
	#category : 'OpenPonk-UML-Metamodel-StateMachines',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'StateMachines'
}

{ #category : 'private - Vertex' }
OPUMLFinalState >> basicIncomings [
	^ (sharedGeneralizations at: #Vertex) basicIncomings
]

{ #category : 'private - Vertex' }
OPUMLFinalState >> basicOutgoings [
	^ (sharedGeneralizations at: #Vertex) basicOutgoings
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - State' }
OPUMLFinalState >> connectionPoints [
	^ (sharedGeneralizations at: #State) connectionPoints
]

{ #category : 'accessing - State' }
OPUMLFinalState >> connectionPoints: aPseudostate [
	(sharedGeneralizations at: #State) connectionPoints: aPseudostate
]

{ #category : 'accessing - State' }
OPUMLFinalState >> connections [
	^ (sharedGeneralizations at: #State) connections
]

{ #category : 'accessing - State' }
OPUMLFinalState >> connections: aConnectionPointReference [
	(sharedGeneralizations at: #State) connections: aConnectionPointReference
]

{ #category : 'accessing - Vertex' }
OPUMLFinalState >> container [
	^ (sharedGeneralizations at: #Vertex) container
]

{ #category : 'accessing - Vertex' }
OPUMLFinalState >> container: aRegion [
	(sharedGeneralizations at: #Vertex) container: aRegion
]

{ #category : 'accessing - State' }
OPUMLFinalState >> deferrableTriggers [
	^ (sharedGeneralizations at: #State) deferrableTriggers
]

{ #category : 'accessing - State' }
OPUMLFinalState >> deferrableTriggers: aTrigger [
	(sharedGeneralizations at: #State) deferrableTriggers: aTrigger
]

{ #category : 'accessing - State' }
OPUMLFinalState >> doActivity [
	^ (sharedGeneralizations at: #State) doActivity
]

{ #category : 'accessing - State' }
OPUMLFinalState >> doActivity: aBehavior [
	(sharedGeneralizations at: #State) doActivity: aBehavior
]

{ #category : 'accessing - Namespace' }
OPUMLFinalState >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLFinalState >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - State' }
OPUMLFinalState >> entry [
	^ (sharedGeneralizations at: #State) entry
]

{ #category : 'accessing - State' }
OPUMLFinalState >> entry: aBehavior [
	(sharedGeneralizations at: #State) entry: aBehavior
]

{ #category : 'accessing - State' }
OPUMLFinalState >> exit [
	^ (sharedGeneralizations at: #State) exit
]

{ #category : 'accessing - State' }
OPUMLFinalState >> exit: aBehavior [
	(sharedGeneralizations at: #State) exit: aBehavior
]

{ #category : 'accessing - Namespace' }
OPUMLFinalState >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - Vertex' }
OPUMLFinalState >> incomings [
	^ (sharedGeneralizations at: #Vertex) incomings
]

{ #category : 'initialization' }
OPUMLFinalState >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #State.
	}
]

{ #category : 'initialization' }
OPUMLFinalState >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Vertex put: (OPUMLVertex newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #State put: (OPUMLState newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #FinalState put: self.
]

{ #category : 'accessing - State' }
OPUMLFinalState >> isComposite [
	^ (sharedGeneralizations at: #State) isComposite
]

{ #category : 'accessing - RedefinableElement' }
OPUMLFinalState >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLFinalState >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - State' }
OPUMLFinalState >> isOrthogonal [
	^ (sharedGeneralizations at: #State) isOrthogonal
]

{ #category : 'accessing - State' }
OPUMLFinalState >> isSimple [
	^ (sharedGeneralizations at: #State) isSimple
]

{ #category : 'accessing - State' }
OPUMLFinalState >> isSubmachineState [
	^ (sharedGeneralizations at: #State) isSubmachineState
]

{ #category : 'accessing - Namespace' }
OPUMLFinalState >> members [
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
OPUMLFinalState >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - Vertex' }
OPUMLFinalState >> outgoings [
	^ (sharedGeneralizations at: #Vertex) outgoings
]

{ #category : 'accessing' }
OPUMLFinalState >> ownedElements [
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
OPUMLFinalState >> ownedMembers [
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
OPUMLFinalState >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLFinalState >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLFinalState >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLFinalState >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - RedefinableElement' }
OPUMLFinalState >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedState ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - State' }
OPUMLFinalState >> redefinedState [
	^ (sharedGeneralizations at: #State) redefinedState
]

{ #category : 'accessing - State' }
OPUMLFinalState >> redefinedState: aState [
	(sharedGeneralizations at: #State) redefinedState: aState
]

{ #category : 'accessing - State' }
OPUMLFinalState >> redefinitionContext [
	^ (sharedGeneralizations at: #State) redefinitionContext
]

{ #category : 'accessing - RedefinableElement' }
OPUMLFinalState >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ self redefinitionContext ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - State' }
OPUMLFinalState >> regions [
	^ (sharedGeneralizations at: #State) regions
]

{ #category : 'accessing - State' }
OPUMLFinalState >> regions: aRegion [
	(sharedGeneralizations at: #State) regions: aRegion
]

{ #category : 'accessing - State' }
OPUMLFinalState >> stateInvariant [
	^ (sharedGeneralizations at: #State) stateInvariant
]

{ #category : 'accessing - State' }
OPUMLFinalState >> stateInvariant: aConstraint [
	(sharedGeneralizations at: #State) stateInvariant: aConstraint
]

{ #category : 'accessing - State' }
OPUMLFinalState >> submachine [
	^ (sharedGeneralizations at: #State) submachine
]

{ #category : 'accessing - State' }
OPUMLFinalState >> submachine: aStateMachine [
	(sharedGeneralizations at: #State) submachine: aStateMachine
]

{ #category : 'subsetting' }
OPUMLFinalState >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #ownedRules ifTrue: [ ^ #( #stateInvariant: ) ].
	^ #(  )
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLFinalState >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
