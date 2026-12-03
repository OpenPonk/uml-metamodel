"
A deployment is the allocation of an artifact or artifact instance to a deployment target.
A component deployment is the deployment of one or more artifacts or artifact instances to a deployment target, optionally parameterized by a deployment specification. Examples are executables and configuration files.
"
Class {
	#name : 'OPUMLDeployment',
	#superclass : 'OPUMLElement',
	#instVars : [
		'deployedArtifacts',
		'configurations',
		'location'
	],
	#category : 'OpenPonk-UML-Metamodel-Deployments',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Deployments'
}

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Dependency' }
OPUMLDeployment >> clients [
	^ (sharedGeneralizations at: #Dependency) clients
]

{ #category : 'accessing - Dependency' }
OPUMLDeployment >> clients: aNamedElement [
	(sharedGeneralizations at: #Dependency) clients: aNamedElement
]

{ #category : 'accessing' }
OPUMLDeployment >> configurations [
	"The specification of properties that parameterize the deployment and execution of one or more Artifacts."
	^ configurations ifNil: [ configurations := (OPUMLToManyLinks on: self identity opposite: #deployment:) slotSelector: #configurations; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLDeployment >> configurations: aDeploymentSpecification [
	"The specification of properties that parameterize the deployment and execution of one or more Artifacts."
	self configurations replaceAllWith: aDeploymentSpecification
]

{ #category : 'accessing' }
OPUMLDeployment >> deployedArtifacts [
	"The Artifacts that are deployed onto a Node. This association specializes the supplier association."
	^ deployedArtifacts ifNil: [ deployedArtifacts := (OPUMLToManyLinks on: self identity) supersetSelectors: #( #suppliers ); yourself ]
]

{ #category : 'accessing' }
OPUMLDeployment >> deployedArtifacts: aDeployedArtifact [
	"The Artifacts that are deployed onto a Node. This association specializes the supplier association."
	self deployedArtifacts replaceAllWith: aDeployedArtifact
]

{ #category : 'initialization' }
OPUMLDeployment >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Dependency.
	}
]

{ #category : 'initialization' }
OPUMLDeployment >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Dependency put: (OPUMLDependency newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Deployment put: self.
]

{ #category : 'accessing' }
OPUMLDeployment >> location [
	"The DeployedTarget which is the target of a Deployment."
	^ location
]

{ #category : 'accessing' }
OPUMLDeployment >> location: aDeploymentTarget [
	"The DeployedTarget which is the target of a Deployment."
	| anOldLocation |
	anOldLocation := location.
	location := aDeploymentTarget.
	(OPUMLToOneLink on: self identity slot: #location:)
		oppositeToMany: #deployments;
		supersetSelectors: #( #clients );
		updateFrom: anOldLocation to: location
]

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLDeployment >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self configurations do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDeployment >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDeployment >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - NamedElement' }
OPUMLDeployment >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Relationship' }
OPUMLDeployment >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self clients do: [ :each | collectedElements addIfNotPresent: each ].
	self suppliers do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLDeployment >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self clients asArray
]

{ #category : 'subsetting' }
OPUMLDeployment >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #clients ifTrue: [ ^ #( #location: ) ].
	aSlotSelector == #suppliers ifTrue: [ ^ #( #deployedArtifacts ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - Dependency' }
OPUMLDeployment >> suppliers [
	^ (sharedGeneralizations at: #Dependency) suppliers
]

{ #category : 'accessing - Dependency' }
OPUMLDeployment >> suppliers: aNamedElement [
	(sharedGeneralizations at: #Dependency) suppliers: aNamedElement
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLDeployment >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self suppliers asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDeployment >> templateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) templateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDeployment >> templateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) templateParameter: aTemplateParameter
]

{ #category : 'accessing - PackageableElement' }
OPUMLDeployment >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLDeployment >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
